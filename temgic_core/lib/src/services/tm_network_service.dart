import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

/// Validates real internet connectivity.
///
/// Combines the device network state with an actual internet check (DNS lookup
/// and HTTP HEAD requests), which is more reliable than only checking the radio
/// status. All checks run in parallel and the **first one to succeed wins**;
/// the remaining HTTP checks are cancelled.
class TmNetworkService {
  /// Default endpoints used for the HTTP checks.
  static const List<String> defaultEndpoints = [
    'https://www.google.com',
    'https://www.cloudflare.com',
    'https://1.1.1.1',
  ];

  final Dio _dio;
  final Connectivity _connectivity = Connectivity();
  final List<String> _endpoints;
  final String? _dnsHost;
  final Duration _overallTimeout;
  final Duration _perCheckTimeout;
  final Duration _cacheTtl;

  bool? _cachedResult;
  DateTime? _cachedAt;

  TmNetworkService(
    this._dio, {
    List<String>? endpoints,
    String? dnsHost = 'google.com',
    Duration overallTimeout = const Duration(seconds: 4),
    Duration perCheckTimeout = const Duration(seconds: 3),
    Duration cacheTtl = const Duration(seconds: 2),
  }) : _endpoints = endpoints ?? defaultEndpoints,
       _dnsHost = dnsHost,
       _overallTimeout = overallTimeout,
       _perCheckTimeout = perCheckTimeout,
       _cacheTtl = cacheTtl;

  /// Emits `true`/`false` whenever connectivity changes.
  ///
  /// Forces a fresh check and invalidates the cache when the device reports no
  /// connectivity.
  Stream<bool> get onConnectivityChanged => _connectivity.onConnectivityChanged.asyncMap((results) {
    if (results.contains(ConnectivityResult.none)) {
      invalidateCache();
      return false;
    }
    return hasInternetConnection(forceRefresh: true);
  });

  /// Returns `true` only if the device is on a network and internet is reachable.
  ///
  /// The result is cached for [cacheTtl] to avoid firing several requests on
  /// every API call. Use [forceRefresh] to bypass the cache.
  Future<bool> hasInternetConnection({bool forceRefresh = false}) async {
    final cachedResult = _cachedResult;
    final cachedAt = _cachedAt;
    if (!forceRefresh && cachedResult != null && cachedAt != null && DateTime.now().difference(cachedAt) < _cacheTtl) {
      return cachedResult;
    }

    var result = false;
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      if (!connectivityResult.contains(ConnectivityResult.none)) {
        result = await _checkInternetAccess();
      }
    } catch (_) {
      result = false;
    }

    _cachedResult = result;
    _cachedAt = DateTime.now();
    return result;
  }

  /// Clears the cached connectivity result.
  void invalidateCache() {
    _cachedResult = null;
    _cachedAt = null;
  }

  Future<bool> _checkInternetAccess() {
    final cancelToken = CancelToken();

    return raceForFirstSuccess(
      <Future<bool>>[
        if (_dnsHost != null) _dnsCheck(_dnsHost),
        for (final endpoint in _endpoints) _httpHeadCheck(endpoint, cancelToken),
      ],
      timeout: _overallTimeout,
      onWinner: () {
        if (!cancelToken.isCancelled) cancelToken.cancel('connection confirmed');
      },
    ).whenComplete(() {
      if (!cancelToken.isCancelled) cancelToken.cancel('done');
    });
  }

  Future<bool> _dnsCheck(String host) async {
    try {
      final result = await InternetAddress.lookup(host).timeout(_perCheckTimeout);
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<bool> _httpHeadCheck(String endpoint, CancelToken cancelToken) async {
    try {
      final response = await _dio.head<dynamic>(
        endpoint,
        cancelToken: cancelToken,
        options: Options(
          sendTimeout: _perCheckTimeout,
          receiveTimeout: _perCheckTimeout,
          validateStatus: (status) => status != null && status < 500,
        ),
      );
      return response.statusCode != null && response.statusCode! < 500;
    } catch (_) {
      return false;
    }
  }

  /// Current connectivity type (wifi, mobile, ethernet, none, ...).
  Future<ConnectivityResult> getConnectivityType() async {
    final results = await _connectivity.checkConnectivity();
    return results.first;
  }

  /// Polls the connection status at a fixed [interval].
  Stream<bool> monitorConnection({Duration interval = const Duration(seconds: 10)}) {
    return Stream<void>.periodic(interval).asyncMap((_) => hasInternetConnection(forceRefresh: true));
  }
}

/// Completes with `true` as soon as the first check in [checks] succeeds.
///
/// Every check is normalized: a `false` value or a thrown error is treated as a
/// failed check. If all checks fail, or [timeout] elapses first, resolves to
/// `false`. [onWinner] runs once, right before resolving `true`, so callers can
/// cancel the remaining work.
///
/// Visible for testing; not part of the public API.
Future<bool> raceForFirstSuccess(
  Iterable<Future<bool>> checks, {
  required Duration timeout,
  void Function()? onWinner,
}) async {
  final completer = Completer<bool>();

  void complete(bool value) {
    if (!completer.isCompleted) completer.complete(value);
  }

  final normalized = checks.map((check) async {
    try {
      return await check;
    } catch (_) {
      return false;
    }
  }).toList();

  for (final check in normalized) {
    check.then((succeeded) {
      if (succeeded && !completer.isCompleted) {
        onWinner?.call();
        complete(true);
      }
    });
  }

  Future.wait(normalized).whenComplete(() => complete(false));

  return completer.future.timeout(
    timeout,
    onTimeout: () {
      complete(false);
      return false;
    },
  );
}
