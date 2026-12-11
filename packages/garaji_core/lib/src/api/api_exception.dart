import '../l10n/strings/errors.dart';
import 'error_codes.dart';

enum ApiFailureKind { network, timeout, cancelled, server, unknown }

class ApiException implements Exception {
  ApiException({
    required this.statusCode,
    required this.errorCode,
    required this.messageAr,
    this.errors,
    this.data,
    this.kind = ApiFailureKind.server,
    this.retryAfter,
    this.cause,
  });

  factory ApiException.network([Object? cause]) => ApiException(
        statusCode: 0,
        errorCode: null,
        messageAr: ErrorStrings.network,
        kind: ApiFailureKind.network,
        cause: cause,
      );

  factory ApiException.timeout([Object? cause]) => ApiException(
        statusCode: 0,
        errorCode: null,
        messageAr: ErrorStrings.timeout,
        kind: ApiFailureKind.timeout,
        cause: cause,
      );

  factory ApiException.cancelled([Object? cause]) => ApiException(
        statusCode: 0,
        errorCode: null,
        messageAr: ErrorStrings.unknown,
        kind: ApiFailureKind.cancelled,
        cause: cause,
      );

  factory ApiException.unknown([Object? cause]) => ApiException(
        statusCode: 0,
        errorCode: null,
        messageAr: ErrorStrings.unknown,
        kind: ApiFailureKind.unknown,
        cause: cause,
      );

  final int statusCode;
  final String? errorCode;
  final String messageAr;
  final Map<String, List<String>>? errors;
  final Map<String, dynamic>? data;
  final ApiFailureKind kind;
  final Duration? retryAfter;
  final Object? cause;

  bool get isNetwork =>
      kind == ApiFailureKind.network || kind == ApiFailureKind.timeout;

  bool get isSessionExpired => errorCode == ErrorCodes.unauthenticated;

  bool get isValidation => errorCode == ErrorCodes.validation;

  bool hasCode(String code) => errorCode == code;

  bool hasAnyCode(Iterable<String> codes) =>
      errorCode != null && codes.contains(errorCode);

  String? fieldError(String field) {
    final list = errors?[field];
    return (list == null || list.isEmpty) ? null : list.first;
  }

  String? get firstFieldError {
    final entries = errors?.entries;
    if (entries == null || entries.isEmpty) return null;
    final first = entries.first.value;
    return first.isEmpty ? null : first.first;
  }

  T? dataValue<T>(String key) {
    final value = data?[key];
    return value is T ? value : null;
  }

  @override
  String toString() => 'ApiException($statusCode, $errorCode): $messageAr';
}
