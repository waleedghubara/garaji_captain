import 'package:dio/dio.dart';

import '../error_codes.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.readToken,
    required this.onSessionExpired,
  });

  final String? Function() readToken;
  final void Function() onSessionExpired;

  static const List<String> _exemptPathPrefixes = ['/auth/'];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = readToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _detectExpiry(response.statusCode, response.data, response.requestOptions);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _detectExpiry(err.response?.statusCode, err.response?.data,
        err.requestOptions,);
    handler.next(err);
  }

  void _detectExpiry(int? status, Object? body, RequestOptions request) {
    if (status != 401 || _isExempt(request.path)) return;
    final code = body is Map ? body['error_code'] : null;
    if (code != ErrorCodes.unauthenticated) return;
    if (!_sentWithLiveToken(request)) return;
    onSessionExpired();
  }

  bool _sentWithLiveToken(RequestOptions request) {
    final live = readToken();
    if (live == null || live.isEmpty) return false;
    return request.headers['Authorization'] == 'Bearer $live';
  }

  bool _isExempt(String path) =>
      _exemptPathPrefixes.any((prefix) => path.startsWith(prefix));
}
