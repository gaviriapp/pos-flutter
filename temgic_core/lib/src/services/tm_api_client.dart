import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../errors/tm_exceptions.dart';
import 'tm_network_service.dart';

/// Generic API client for consuming REST APIs with Dio.
///
/// Features:
/// - Validates internet connectivity before each request.
/// - Maps HTTP/Dio errors to typed [TmAppException]s (technical only).
/// - Configurable timeouts.
/// - Optional request/response logging with Talker.
///
/// This client never produces user-facing text: repositories convert the
/// thrown exceptions into controlled failures.
class TmApiClient {
  final Dio _dio;
  final Talker? talker;
  final TmNetworkService? networkService;

  TmApiClient({
    required String baseUrl,
    this.talker,
    this.networkService,
    Dio? dio,
    Duration connectTimeout = const Duration(seconds: 10),
    Duration receiveTimeout = const Duration(seconds: 20),
    Duration sendTimeout = const Duration(seconds: 10),
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl,
               connectTimeout: connectTimeout,
               receiveTimeout: receiveTimeout,
               sendTimeout: sendTimeout,
               validateStatus: (_) => true,
               headers: {'Accept': 'application/json', 'Content-Type': 'application/json'},
             ),
           ) {
    if (talker != null) {
      _dio.interceptors.add(
        TalkerDioLogger(
          talker: talker,
          settings: const TalkerDioLoggerSettings(printRequestHeaders: true, printResponseHeaders: true),
        ),
      );
    }
  }

  /// Access the underlying Dio instance for advanced configurations.
  Dio get dio => _dio;

  String? _extractServerMessage(Response<dynamic> res) {
    final data = res.data;
    if (data is Map<String, dynamic>) {
      return data['statusMessage']?.toString() ??
          data['message']?.toString() ??
          data['error']?.toString() ??
          data['detail']?.toString();
    }
    if (data is String && data.isNotEmpty) return data;
    return null;
  }

  /// Maps HTTP status codes to technical exceptions.
  Never _throwForStatus(Response<dynamic> res) {
    final code = res.statusCode ?? 0;
    final detail = _extractServerMessage(res);

    if (code >= 200 && code < 300) {
      throw StateError('Should not call _throwForStatus on success');
    }

    switch (code) {
      case 401:
        throw TmUnauthorizedException(message: detail ?? 'HTTP $code: Unauthorized');
      case 403:
        throw TmForbiddenException(message: detail ?? 'HTTP $code: Forbidden');
      case 404:
        throw TmNotFoundException(message: detail ?? 'HTTP $code: Not found');
      case 408:
        throw TmCustomTimeoutException(message: detail ?? 'HTTP $code: Request timeout');
      case 422:
        throw TmValidationException(message: detail ?? 'HTTP $code: Unprocessable entity');
      default:
        if (code >= 500) {
          throw TmServerException(message: detail ?? 'HTTP $code: Server error');
        }
        throw TmUnknownException(message: detail ?? 'HTTP $code: Unexpected status');
    }
  }

  /// Maps Dio exceptions to technical exceptions.
  Never _mapAndThrowDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        throw TmCustomTimeoutException(message: e.message ?? 'Timeout');
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        throw TmConnectionException(message: e.message ?? 'Network error');
      case DioExceptionType.cancel:
        throw TmUnknownException(message: 'Request cancelled');
      case DioExceptionType.badCertificate:
        throw TmConnectionException(message: 'Bad certificate');
      case DioExceptionType.badResponse:
        final response = e.response;
        if (response != null) _throwForStatus(response);
        throw TmUnknownException(message: 'Bad response without status');
    }
  }

  /// Generic HTTP request supporting GET, POST, PUT, PATCH and DELETE.
  Future<Response<T>> request<T>({
    required String method,
    required String endpoint,
    Map<String, dynamic>? query,
    dynamic body,
    Map<String, String>? headers,
  }) async {
    if (networkService != null) {
      final hasConnection = await networkService!.hasInternetConnection();
      if (!hasConnection) {
        throw TmConnectionException(message: 'No internet connection available');
      }
    }

    try {
      final options = Options(headers: headers);
      late Response<T> res;

      switch (method.toUpperCase()) {
        case 'GET':
          res = await _dio.get<T>(endpoint, queryParameters: query, options: options);
        case 'POST':
          res = await _dio.post<T>(endpoint, data: body, queryParameters: query, options: options);
        case 'PUT':
          res = await _dio.put<T>(endpoint, data: body, queryParameters: query, options: options);
        case 'PATCH':
          res = await _dio.patch<T>(endpoint, data: body, queryParameters: query, options: options);
        case 'DELETE':
          res = await _dio.delete<T>(endpoint, data: body, queryParameters: query, options: options);
        default:
          throw TmUnknownException(message: 'HTTP method $method not supported');
      }

      if ((res.statusCode ?? 0) < 200 || (res.statusCode ?? 0) >= 300) {
        _throwForStatus(res);
      }

      return res;
    } on DioException catch (e) {
      _mapAndThrowDioError(e);
    } catch (e) {
      if (e is TmAppException) rethrow;
      throw TmUnknownException(message: 'TmApiClient error: $e');
    }
  }

  Future<Map<String, dynamic>> getJson(
    String endpoint, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) async {
    final r = await request<Map<String, dynamic>>(method: 'GET', endpoint: endpoint, query: query, headers: headers);
    final data = r.data;
    if (data is Map<String, dynamic>) return data;
    throw TmUnknownException(message: 'Unexpected response format (expected object)');
  }

  Future<List<dynamic>> getList(String endpoint, {Map<String, dynamic>? query, Map<String, String>? headers}) async {
    final r = await request<List<dynamic>>(method: 'GET', endpoint: endpoint, query: query, headers: headers);
    final data = r.data;
    if (data is List) return data;
    throw TmUnknownException(message: 'Unexpected response format (expected list)');
  }

  Future<Response<T>> get<T>(String endpoint, {Map<String, dynamic>? query, Map<String, String>? headers}) {
    return request<T>(method: 'GET', endpoint: endpoint, query: query, headers: headers);
  }

  Future<Response<T>> post<T>(
    String endpoint, {
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) {
    return request<T>(method: 'POST', endpoint: endpoint, body: body, query: query, headers: headers);
  }

  Future<Response<T>> put<T>(
    String endpoint, {
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) {
    return request<T>(method: 'PUT', endpoint: endpoint, body: body, query: query, headers: headers);
  }

  Future<Response<T>> patch<T>(
    String endpoint, {
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) {
    return request<T>(method: 'PATCH', endpoint: endpoint, body: body, query: query, headers: headers);
  }

  Future<Response<T>> delete<T>(
    String endpoint, {
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) {
    return request<T>(method: 'DELETE', endpoint: endpoint, body: body, query: query, headers: headers);
  }
}
