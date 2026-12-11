import '../l10n/strings/errors.dart';
import 'api_exception.dart';

class ApiMeta {
  const ApiMeta({this.serverTime, this.pagination, this.cached, this.estimated});

  factory ApiMeta.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const ApiMeta();
    final rawPagination = json['pagination'];
    return ApiMeta(
      serverTime: _parseDate(json['server_time']),
      pagination: rawPagination is Map
          ? PageInfo.fromJson(Map<String, dynamic>.from(rawPagination))
          : null,
      cached: json['cached'] as bool?,
      estimated: json['estimated'] as bool?,
    );
  }

  final DateTime? serverTime;
  final PageInfo? pagination;
  final bool? cached;
  final bool? estimated;

  static DateTime? _parseDate(Object? value) =>
      value is String ? DateTime.tryParse(value) : null;
}

class PageInfo {
  const PageInfo({
    required this.page,
    required this.perPage,
    required this.total,
    required this.hasMore,
  });

  factory PageInfo.fromJson(Map<String, dynamic> json) => PageInfo(
        page: _asInt(json['page']) ?? 1,
        perPage: _asInt(json['per_page']) ?? 25,
        total: _asInt(json['total']) ?? 0,
        hasMore: json['has_more'] == true,
      );

  final int page;
  final int perPage;
  final int total;
  final bool hasMore;

  static int? _asInt(Object? v) =>
      v is int ? v : (v is num ? v.toInt() : int.tryParse('${v ?? ''}'));
}

class Paginated<T> {
  const Paginated({required this.items, required this.page});

  final List<T> items;
  final PageInfo page;

  bool get hasMore => page.hasMore;
  bool get isEmpty => items.isEmpty;
  int get length => items.length;
}

class ApiEnvelope<T> {
  const ApiEnvelope({
    required this.success,
    required this.data,
    required this.message,
    required this.meta,
    this.errorCode,
  });

  final bool success;
  final T data;
  final String message;
  final String? errorCode;
  final ApiMeta meta;

  static ApiEnvelope<T> parse<T>(
    Object? body, {
    required int statusCode,
    required T Function(Object? data) parse,
  }) {
    if (body is! Map) {
      throw ApiException(
        statusCode: statusCode,
        errorCode: null,
        messageAr: ErrorStrings.unknown,
        kind: ApiFailureKind.unknown,
      );
    }
    final json = Map<String, dynamic>.from(body);
    final meta = ApiMeta.fromJson(
      json['meta'] is Map ? Map<String, dynamic>.from(json['meta'] as Map) : null,
    );
    final success = json['success'] == true;
    final message = (json['message'] as String?)?.trim() ?? '';
    final errorCode = json['error_code'] as String?;

    if (!success || statusCode >= 400) {
      throw ApiException(
        statusCode: statusCode,
        errorCode: errorCode,
        messageAr: message.isNotEmpty ? message : ErrorStrings.of(errorCode),
        errors: _parseErrors(json['errors']),
        data: json['data'] is Map
            ? Map<String, dynamic>.from(json['data'] as Map)
            : null,
      );
    }

    return ApiEnvelope<T>(
      success: true,
      data: parse(json['data']),
      message: message,
      errorCode: null,
      meta: meta,
    );
  }

  static Map<String, List<String>>? _parseErrors(Object? raw) {
    if (raw is! Map) return null;
    final result = <String, List<String>>{};
    raw.forEach((key, value) {
      if (value is List) {
        result['$key'] = value.map((e) => '$e').toList();
      } else if (value != null) {
        result['$key'] = ['$value'];
      }
    });
    return result.isEmpty ? null : result;
  }
}
