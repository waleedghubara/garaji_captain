import 'dart:convert';

import 'package:garaji_core/garaji_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'stats_policy.dart';

class CachedStats {
  const CachedStats({required this.stats, required this.savedAt});

  final CaptainStats stats;
  final DateTime savedAt;
}

class StatsCache {
  const StatsCache(this._prefs);

  final SharedPreferences _prefs;

  static Future<StatsCache> open() async =>
      StatsCache(await SharedPreferences.getInstance());

  static const String _prefix = 'stats.';

  CachedStats? read(StatsPeriod period) {
    final raw = _prefs.getString(_key(period));
    final at = _prefs.getInt('${_key(period)}.at');
    if (raw == null || at == null) return null;
    try {
      return CachedStats(
        stats: CaptainStats.fromJson(jsonDecode(raw) as Map<String, dynamic>),
        savedAt: DateTime.fromMillisecondsSinceEpoch(at),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> write(StatsPeriod period, CaptainStats stats, {DateTime? now}) async {
    await _prefs.setString(_key(period), jsonEncode(stats.toJson()));
    await _prefs.setInt(
      '${_key(period)}.at',
      (now ?? DateTime.now()).millisecondsSinceEpoch,
    );
  }

  Future<void> clearAll() async {
    final keys = _prefs.getKeys().where((key) => key.startsWith(_prefix));
    for (final key in keys.toList()) {
      await _prefs.remove(key);
    }
  }

  static String _key(StatsPeriod period) => '$_prefix${period.value}';
}
