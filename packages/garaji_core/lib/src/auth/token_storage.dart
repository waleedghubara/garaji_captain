import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  TokenStorage({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(),
              iOptions: IOSOptions(
                accountName: 'garaji_user_data',
                synchronizable: false,
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
            );

  final FlutterSecureStorage _storage;

  static const String _kToken = 'auth_token';
  static const String _kUserType = 'user_type';
  static const String _kUserJson = 'user_json';
  static const String _kDeviceId = 'device_id';
  static const String _kFcmToken = 'fcm_token';

  String? _cachedToken;
  String? get cachedToken => _cachedToken;

  Future<String?> warmUp() async {
    _cachedToken = await _storage.read(key: _kToken);
    return _cachedToken;
  }

  Future<void> saveSession({
    required String token,
    required String userType,
    Map<String, dynamic>? user,
  }) async {
    _cachedToken = token;
    await _storage.write(key: _kToken, value: token);
    await _storage.write(key: _kUserType, value: userType);
    if (user != null) {
      await _storage.write(key: _kUserJson, value: jsonEncode(user));
    }
  }

  Future<void> saveUser(Map<String, dynamic> user) =>
      _storage.write(key: _kUserJson, value: jsonEncode(user));

  Future<String?> readUserType() => _storage.read(key: _kUserType);

  Future<Map<String, dynamic>?> readUser() async {
    final raw = await _storage.read(key: _kUserJson);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } catch (_) {
      return null;
    }
  }

  Future<String?> readDeviceId() => _storage.read(key: _kDeviceId);
  Future<void> saveDeviceId(String id) =>
      _storage.write(key: _kDeviceId, value: id);

  Future<String?> readFcmToken() => _storage.read(key: _kFcmToken);
  Future<void> saveFcmToken(String token) =>
      _storage.write(key: _kFcmToken, value: token);

  Future<void> clearSession() async {
    _cachedToken = null;
    await _storage.delete(key: _kToken);
    await _storage.delete(key: _kUserType);
    await _storage.delete(key: _kUserJson);
  }
}
