import 'dart:async';
import 'dart:typed_data';

import 'package:connectivity_plus_platform_interface/connectivity_plus_platform_interface.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_core/src/services/tm_network_service.dart';

class _FakeHttpAdapter implements HttpClientAdapter {
  _FakeHttpAdapter({required this.succeeds});

  bool Function(String url) succeeds;

  int requestCount = 0;
  int headCount = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requestCount++;
    if (options.method == 'HEAD') headCount++;
    if (!succeeds(options.uri.toString())) {
      throw DioException.connectionError(requestOptions: options, reason: 'fake failure');
    }
    return ResponseBody.fromString('', 204);
  }

  @override
  void close({bool force = false}) {}
}

class _FakeConnectivity extends ConnectivityPlatform {
  _FakeConnectivity(this._results);

  List<ConnectivityResult> _results;
  int checkCount = 0;

  set results(List<ConnectivityResult> value) => _results = value;

  @override
  Future<List<ConnectivityResult>> checkConnectivity() async {
    checkCount++;
    return _results;
  }

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged => const Stream.empty();
}

void main() {
  group('raceForFirstSuccess', () {
    test('resolves true with the first successful check', () async {
      final slowFailure = Future<bool>.delayed(const Duration(milliseconds: 50), () => false);
      final fastSuccess = Future<bool>.delayed(const Duration(milliseconds: 10), () => true);

      final result = await raceForFirstSuccess([slowFailure, fastSuccess], timeout: const Duration(seconds: 1));

      expect(result, isTrue);
    });

    test('resolves false when every check fails', () async {
      final result = await raceForFirstSuccess([
        Future.value(false),
        Future.value(false),
      ], timeout: const Duration(seconds: 1));

      expect(result, isFalse);
    });

    test('treats thrown errors as failed checks', () async {
      final result = await raceForFirstSuccess([
        Future<bool>.error(Exception('boom')),
        Future.value(false),
      ], timeout: const Duration(seconds: 1));

      expect(result, isFalse);
    });

    test('resolves false on timeout', () async {
      final result = await raceForFirstSuccess([
        Future<bool>.delayed(const Duration(milliseconds: 100), () => true),
      ], timeout: const Duration(milliseconds: 10));

      expect(result, isFalse);
    });

    test('calls onWinner once', () async {
      var winnerCalls = 0;

      final result = await raceForFirstSuccess(
        [Future.value(true), Future.value(true)],
        timeout: const Duration(seconds: 1),
        onWinner: () => winnerCalls++,
      );

      expect(result, isTrue);
      expect(winnerCalls, 1);
    });
  });

  group('TmNetworkService', () {
    late ConnectivityPlatform previousPlatform;

    setUp(() {
      previousPlatform = ConnectivityPlatform.instance;
    });

    tearDown(() {
      ConnectivityPlatform.instance = previousPlatform;
    });

    TmNetworkService buildService(
      _FakeHttpAdapter adapter,
      _FakeConnectivity connectivity, {
      Duration cacheTtl = const Duration(seconds: 2),
    }) {
      ConnectivityPlatform.instance = connectivity;
      final dio = Dio()..httpClientAdapter = adapter;
      return TmNetworkService(dio, endpoints: const ['https://fake.local'], dnsHost: null, cacheTtl: cacheTtl);
    }

    test('returns true when an endpoint responds', () async {
      final adapter = _FakeHttpAdapter(succeeds: (_) => true);
      final service = buildService(adapter, _FakeConnectivity([ConnectivityResult.wifi]));

      expect(await service.hasInternetConnection(), isTrue);
    });

    test('returns false when every endpoint fails', () async {
      final adapter = _FakeHttpAdapter(succeeds: (_) => false);
      final service = buildService(adapter, _FakeConnectivity([ConnectivityResult.mobile]));

      expect(await service.hasInternetConnection(), isFalse);
    });

    test('returns false and skips checks when there is no connectivity', () async {
      final adapter = _FakeHttpAdapter(succeeds: (_) => true);
      final service = buildService(adapter, _FakeConnectivity([ConnectivityResult.none]));

      expect(await service.hasInternetConnection(), isFalse);
      expect(adapter.requestCount, 0);
    });

    test('caches the result within the ttl and honors forceRefresh', () async {
      final adapter = _FakeHttpAdapter(succeeds: (_) => true);
      final service = buildService(adapter, _FakeConnectivity([ConnectivityResult.wifi]));

      expect(await service.hasInternetConnection(), isTrue);
      expect(adapter.headCount, 1);

      adapter.succeeds = (_) => false;

      // Cached: no new request is fired.
      expect(await service.hasInternetConnection(), isTrue);
      expect(adapter.headCount, 1);

      // Bypasses the cache and picks up the new (failing) state.
      expect(await service.hasInternetConnection(forceRefresh: true), isFalse);
      expect(adapter.headCount, 2);
    });

    test('invalidateCache forces a new check', () async {
      final adapter = _FakeHttpAdapter(succeeds: (_) => true);
      final service = buildService(adapter, _FakeConnectivity([ConnectivityResult.wifi]));

      expect(await service.hasInternetConnection(), isTrue);
      service.invalidateCache();
      expect(await service.hasInternetConnection(), isTrue);
      expect(adapter.headCount, 2);
    });

    test('getConnectivityType returns the active type', () async {
      final adapter = _FakeHttpAdapter(succeeds: (_) => true);
      final service = buildService(adapter, _FakeConnectivity([ConnectivityResult.ethernet]));

      expect(await service.getConnectivityType(), ConnectivityResult.ethernet);
    });
  });
}
