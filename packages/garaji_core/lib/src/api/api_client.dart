import 'package:dio/dio.dart';

import '../config/app_environment.dart';
import '../utils/server_clock.dart';
import 'api_envelope.dart';
import 'api_exception.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/headers_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import 'interceptors/retry_interceptor.dart';
import 'interceptors/server_clock_interceptor.dart';

class ApiClient {
  ApiClient({
    required AppEnvironment environment,
    required ServerClock clock,
    required String Function() appVersion,
    required String Function() platform,
    required String? Function() deviceId,
    required String? Function() readToken,
    required void Function() onSessionExpired,
    HttpClientAdapter? adapter,
    Dio? dio,
  })  : _environment = environment,
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: environment.apiBaseUrl,
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 20),
                sendTimeout: const Duration(seconds: 30),
                responseType: ResponseType.json,
              ),
            ) {
    if (adapter != null) _dio.httpClientAdapter = adapter;
    _dio.interceptors.addAll([
      HeadersInterceptor(
        environment: environment,
        appVersion: appVersion,
        platform: platform,
        deviceId: deviceId,
      ),
      AuthInterceptor(
        readToken: readToken,
        onSessionExpired: onSessionExpired,
      ),
      ServerClockInterceptor(clock),
      RetryInterceptor(dio: _dio),
      const LoggingInterceptor(),
    ]);
  }

  final Dio _dio;
  final AppEnvironment _environment;

  Dio get raw => _dio;
  AppEnvironment get environment => _environment;

  Future<ApiEnvelope<T>> get<T>(
    String path, {
    Map<String, dynamic>? query,
    required T Function(Object? data) parse,
    CancelToken? cancelToken,
  }) =>
      _send(
        method: 'GET',
        path: path,
        query: query,
        parse: parse,
        cancelToken: cancelToken,
      );

  Future<ApiEnvelope<T>> post<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    required T Function(Object? data) parse,
    CancelToken? cancelToken,
  }) =>
      _send(
        method: 'POST',
        path: path,
        body: body,
        query: query,
        parse: parse,
        cancelToken: cancelToken,
      );

  Future<ApiEnvelope<T>> patch<T>(
    String path, {
    Object? body,
    required T Function(Object? data) parse,
  }) =>
      _send(method: 'PATCH', path: path, body: body, parse: parse);

  Future<ApiEnvelope<T>> put<T>(
    String path, {
    Object? body,
    required T Function(Object? data) parse,
  }) =>
      _send(method: 'PUT', path: path, body: body, parse: parse);

  Future<ApiEnvelope<T>> delete<T>(
    String path, {
    Object? body,
    required T Function(Object? data) parse,
  }) =>
      _send(method: 'DELETE', path: path, body: body, parse: parse);

  Future<ApiEnvelope<T>> upload<T>(
    String path, {
    required FormData form,
    String method = 'POST',
    required T Function(Object? data) parse,
  }) =>
      _send(
        method: method,
        path: path,
        body: form,
        parse: parse,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      );

  Future<ApiEnvelope<T>> _send<T>({
    required String method,
    required String path,
    required T Function(Object? data) parse,
    Object? body,
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
    Duration? sendTimeout,
    Duration? receiveTimeout,
  }) async {
    try {
      final response = await _dio.request<dynamic>(
        path,
        data: body,
        queryParameters: _clean(query),
        cancelToken: cancelToken,
        options: Options(
          method: method,
          sendTimeout: sendTimeout,
          receiveTimeout: receiveTimeout,
        ),
      );
      return ApiEnvelope.parse<T>(
        response.data,
        statusCode: response.statusCode ?? 0,
        parse: parse,
      );
    } on DioException catch (error) {
      throw _toApiException(error);
    }
  }

  static Map<String, dynamic>? _clean(Map<String, dynamic>? query) {
    if (query == null) return null;
    final result = <String, dynamic>{};
    query.forEach((key, value) {
      if (value != null) result[key] = value;
    });
    return result.isEmpty ? null : result;
  }

  ApiException _toApiException(DioException error) {
    final response = error.response;
    if (response != null) {
      try {
        ApiEnvelope.parse<void>(
          response.data,
          statusCode: response.statusCode ?? 0,
          parse: (_) {},
        );
      } on ApiException catch (parsed) {
        return _withRetryAfter(parsed, response);
      } catch (_) {
      }
    }
    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        ApiException.timeout(error),
      DioExceptionType.connectionError => ApiException.network(error),
      DioExceptionType.cancel => ApiException.cancelled(error),
      _ => ApiException.unknown(error),
    };
  }

  ApiException _withRetryAfter(ApiException e, Response<dynamic> response) {
    if (e.statusCode != 429) return e;
    final header = response.headers.value('retry-after');
    final seconds = int.tryParse(header ?? '') ??
        (e.data?['retry_after'] as num?)?.toInt();
    if (seconds == null) return e;
    return ApiException(
      statusCode: e.statusCode,
      errorCode: e.errorCode,
      messageAr: e.messageAr,
      errors: e.errors,
      data: e.data,
      kind: e.kind,
      retryAfter: Duration(seconds: seconds),
    );
  }
}
