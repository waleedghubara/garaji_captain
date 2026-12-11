import 'package:dio/dio.dart';

import '../../utils/server_clock.dart';

class ServerClockInterceptor extends Interceptor {
  ServerClockInterceptor(this.clock);

  final ServerClock clock;

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _sync(response);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final response = err.response;
    if (response != null) _sync(response);
    handler.next(err);
  }

  void _sync(Response<dynamic> response) {
    final body = response.data;
    if (body is Map) {
      final meta = body['meta'];
      if (meta is Map) {
        final raw = meta['server_time'];
        if (raw is String) {
          final parsed = DateTime.tryParse(raw);
          if (parsed != null) {
            clock.syncTo(parsed);
            return;
          }
        }
      }
    }
    final dateHeader = response.headers.value('date');
    if (dateHeader == null) return;
    final parsed = _parseHttpDate(dateHeader);
    if (parsed != null) clock.syncTo(parsed);
  }

  static DateTime? _parseHttpDate(String value) {
    try {
      return HttpDateParser.parse(value);
    } catch (_) {
      return null;
    }
  }
}

class HttpDateParser {
  const HttpDateParser._();

  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  static DateTime parse(String value) {
    final parts = value.split(' ');
    if (parts.length < 5) throw const FormatException('bad http date');
    final day = int.parse(parts[1]);
    final month = _months.indexOf(parts[2]) + 1;
    final year = int.parse(parts[3]);
    final time = parts[4].split(':');
    return DateTime.utc(
      year,
      month,
      day,
      int.parse(time[0]),
      int.parse(time[1]),
      int.parse(time[2]),
    );
  }
}
