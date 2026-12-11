import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class PendingOfferStore {
  const PendingOfferStore(this._prefs);

  final SharedPreferences _prefs;

  static const String _key = 'push.shown_offers';

  static const int _limit = 100;

  static Future<PendingOfferStore> open() async =>
      PendingOfferStore(await SharedPreferences.getInstance());

  Set<int> shown({required DateTime now}) {
    final entries = _read();
    return {
      for (final entry in entries.entries)
        if (entry.value.isAfter(now)) entry.key,
    };
  }

  Future<void> remember(int offerId, DateTime expiresAt) async {
    final entries = _read()..[offerId] = expiresAt;

    final trimmed = entries.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    await _write({
      for (final entry in trimmed.take(_limit)) entry.key: entry.value,
    });
  }

  Future<void> forget(int offerId) async {
    final entries = _read()..remove(offerId);
    await _write(entries);
  }

  Future<void> clear() => _prefs.remove(_key);

  Map<int, DateTime> _read() {
    final raw = _prefs.getString(_key);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final entry in decoded.entries)
          int.parse(entry.key): DateTime.parse(entry.value as String),
      };
    } catch (_) {
      return {};
    }
  }

  Future<void> _write(Map<int, DateTime> entries) => _prefs.setString(
        _key,
        jsonEncode({
          for (final entry in entries.entries)
            '${entry.key}': entry.value.toIso8601String(),
        }),
      );
}
