import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../api/endpoints/config_api.dart';
import '../models/config/config.dart';
import '../utils/logger.dart';

class ConfigRepository {
  ConfigRepository({
    required this._api,
    required this._prefs,
    this.freshFor = const Duration(hours: 24),
  });

  final ConfigApi _api;
  final SharedPreferences _prefs;
  final Duration freshFor;

  static const String _kJson = 'config_json';
  static const String _kAt = 'config_cached_at';

  AppConfig? _memory;
  AppConfig? get cached => _memory ?? _readCache();

  bool get isFresh {
    final at = _prefs.getInt(_kAt);
    if (at == null) return false;
    final age = DateTime.now().millisecondsSinceEpoch - at;
    return age < freshFor.inMilliseconds;
  }

  Future<AppConfig> load({Duration timeout = const Duration(seconds: 6)}) async {
    try {
      final config = await _api.config().timeout(timeout);
      await _write(config);
      return _memory = config;
    } catch (error) {
      final fallback = cached;
      if (fallback != null) {
        Log.w('فشل تحديث /config، استُعمل الكاش: $error');
        return fallback;
      }
      rethrow;
    }
  }

  Future<void> refreshInBackground() async {
    try {
      final config = await _api.config();
      await _write(config);
      _memory = config;
    } catch (_) {
    }
  }

  Future<void> _write(AppConfig config) async {
    await _prefs.setString(_kJson, jsonEncode(config.toJson()));
    await _prefs.setInt(_kAt, DateTime.now().millisecondsSinceEpoch);
  }

  AppConfig? _readCache() {
    final raw = _prefs.getString(_kJson);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return _memory = AppConfig.fromJson(Map<String, dynamic>.from(decoded));
    } catch (error) {
      Log.w('كاش /config تالف، سيُتجاهل: $error');
      return null;
    }
  }
}
