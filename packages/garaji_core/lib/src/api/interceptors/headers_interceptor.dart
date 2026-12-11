import 'package:dio/dio.dart';

import '../../config/app_environment.dart';

class HeadersInterceptor extends Interceptor {
  HeadersInterceptor({
    required this.environment,
    required this.appVersion,
    required this.platform,
    required this.deviceId,
  });

  final AppEnvironment environment;
  final String Function() appVersion;
  final String Function() platform;
  final String? Function() deviceId;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.addAll({
      'Accept': 'application/json',
      'Accept-Language': 'ar',
      'X-App': environment.appHeader,
      'X-App-Version': appVersion(),
      'X-Platform': platform(),
      if (deviceId() != null) 'X-Device-Id': deviceId()!,
    });
    handler.next(options);
  }
}
