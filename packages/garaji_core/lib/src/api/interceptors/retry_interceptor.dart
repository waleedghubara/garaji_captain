import 'dart:async';

import 'package:dio/dio.dart';

class RetryInterceptor extends Interceptor {
  RetryInterceptor({
    required this.dio,
    this.maxAttempts = 2,
    this.delays = const [
      Duration(milliseconds: 500),
      Duration(milliseconds: 1500),
    ],
  });

  final Dio dio;
  final int maxAttempts;
  final List<Duration> delays;

  static const Set<int> _retryableStatus = {502, 503, 504};
  static const String _attemptKey = 'garaji_retry_attempt';

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (!_shouldRetry(err)) {
      handler.next(err);
      return;
    }

    final attempt = (options.extra[_attemptKey] as int? ?? 0) + 1;
    if (attempt > maxAttempts) {
      handler.next(err);
      return;
    }

    await Future<void>.delayed(delays[(attempt - 1).clamp(0, delays.length - 1)]);
    options.extra[_attemptKey] = attempt;
    try {
      final response = await dio.fetch<dynamic>(options);
      handler.resolve(response);
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  bool _shouldRetry(DioException err) {
    if (err.requestOptions.method.toUpperCase() != 'GET') return false;
    if (err.type == DioExceptionType.cancel) return false;
    final status = err.response?.statusCode;
    if (status != null) return _retryableStatus.contains(status);
    return err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout;
  }
}
