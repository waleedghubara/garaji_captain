import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

class Log {
  const Log._();

  static const Set<String> _redactedKeys = {
    'authorization',
    'token',
    'access_token',
    'otp_code',
    'password',
    'fcm_token',
    'service_account',
    'code',
  };

  static void d(String message, {String name = 'garaji'}) =>
      _emit(message, name: name, level: 500);

  static void i(String message, {String name = 'garaji'}) =>
      _emit(message, name: name, level: 800);

  static void w(String message, {String name = 'garaji'}) =>
      _emit(message, name: name, level: 900);

  static void e(
    String message, {
    String name = 'garaji',
    Object? error,
    StackTrace? stackTrace,
  }) =>
      _emit(message, name: name, level: 1000, error: error, stack: stackTrace);

  static void _emit(
    String message, {
    required String name,
    required int level,
    Object? error,
    StackTrace? stack,
  }) {
    if (!kDebugMode) return;
    developer.log(message, name: name, level: level, error: error,
        stackTrace: stack,);
  }

  static Map<String, Object?> redact(Map<String, Object?> source) {
    return {
      for (final entry in source.entries)
        entry.key: _redactedKeys.contains(entry.key.toLowerCase())
            ? '***'
            : entry.value,
    };
  }
}
