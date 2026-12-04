import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../services/tm_api_client.dart';
import '../services/tm_local_auth_service.dart';
import '../services/tm_network_service.dart';
import '../services/tm_noop_notification_service.dart';
import '../services/tm_notification_service.dart';
import '../services/tm_secure_storage_service.dart';
import '../services/tm_shared_prefs_service.dart';

/// Service locator instance. Use `tmSl<Type>()` to resolve dependencies.
final GetIt tmSl = GetIt.instance;

/// Configuration required to bootstrap the core services.
class TmCoreConfig {
  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;

  /// Endpoints used to validate internet connectivity. Defaults to
  /// [TmNetworkService.defaultEndpoints] when `null`.
  final List<String>? connectivityEndpoints;

  /// Overall budget for the connectivity race.
  final Duration connectivityTimeout;

  /// How long the connectivity result is cached.
  final Duration connectivityCacheTtl;

  /// Enables Talker HTTP logging through the API client.
  final bool enableLogging;

  const TmCoreConfig({
    required this.baseUrl,
    this.connectTimeout = const Duration(seconds: 10),
    this.receiveTimeout = const Duration(seconds: 20),
    this.sendTimeout = const Duration(seconds: 10),
    this.connectivityEndpoints,
    this.connectivityTimeout = const Duration(seconds: 4),
    this.connectivityCacheTtl = const Duration(seconds: 2),
    this.enableLogging = false,
  });
}

/// Registers the application logger.
///
/// [enabled] is required so each app decides its logging policy (for example,
/// `kDebugMode`). Safe to call before [tmRegisterCore]: if a [Talker] instance
/// is already registered, the existing instance is returned and new settings
/// are ignored.
Talker tmRegisterLogging({
  required bool enabled,
  bool useHistory = true,
  bool useConsoleLogs = true,
  int maxHistoryItems = 1000,
}) {
  if (tmSl.isRegistered<Talker>()) return tmSl<Talker>();

  final talker = TalkerFlutter.init(
    settings: TalkerSettings(
      enabled: enabled,
      useHistory: useHistory,
      useConsoleLogs: useConsoleLogs,
      maxHistoryItems: maxHistoryItems,
    ),
  );

  tmSl.registerLazySingleton<Talker>(() => talker);
  return talker;
}

/// Registers every core service in [tmSl].
///
/// Call once at startup, before `runApp()`. Feature-specific dependencies
/// (datasources, repositories, blocs, analytics) are registered by each app.
Future<void> tmRegisterCore({required TmCoreConfig config}) async {
  tmRegisterLogging(enabled: true);

  final sharedPreferences = await SharedPreferences.getInstance();
  final dio = Dio(
    BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      sendTimeout: config.sendTimeout,
      validateStatus: (_) => true,
      headers: {'Accept': 'application/json', 'Content-Type': 'application/json'},
    ),
  );

  // Dedicated Dio for connectivity checks: no base URL and no interceptors so
  // it never pollutes the app's API logs.
  final networkDio = Dio(
    BaseOptions(
      connectTimeout: config.connectivityTimeout,
      receiveTimeout: config.connectivityTimeout,
      sendTimeout: config.connectivityTimeout,
      validateStatus: (_) => true,
    ),
  );

  tmSl
    ..registerLazySingleton<SharedPreferences>(() => sharedPreferences)
    ..registerLazySingleton<TmSharedPrefsService>(() => TmSharedPrefsService(sharedPreferences))
    ..registerLazySingleton<Dio>(() => dio)
    ..registerLazySingleton<TmNetworkService>(
      () => TmNetworkService(
        networkDio,
        endpoints: config.connectivityEndpoints,
        overallTimeout: config.connectivityTimeout,
        cacheTtl: config.connectivityCacheTtl,
      ),
    )
    ..registerLazySingleton<TmApiClient>(
      () => TmApiClient(
        baseUrl: config.baseUrl,
        dio: dio,
        networkService: tmSl<TmNetworkService>(),
        talker: config.enableLogging ? tmSl<Talker>() : null,
        connectTimeout: config.connectTimeout,
        receiveTimeout: config.receiveTimeout,
        sendTimeout: config.sendTimeout,
      ),
    )
    ..registerLazySingleton<TmSecureStorageService>(TmSecureStorageService.new)
    ..registerLazySingleton<LocalAuthentication>(LocalAuthentication.new)
    ..registerLazySingleton<TmLocalAuthService>(() => TmLocalAuthService(tmSl<LocalAuthentication>()));

  // Register the no-op fallback only when the app has not provided its own
  // notification implementation (register it before calling this function).
  if (!tmSl.isRegistered<TmNotificationService>()) {
    tmSl.registerLazySingleton<TmNotificationService>(TmNoopNotificationService.new);
  }
}
