import 'package:shared_preferences/shared_preferences.dart';

class ChatSeenStore {
  ChatSeenStore(this._prefs);

  final SharedPreferences _prefs;

  static Future<ChatSeenStore> open() async =>
      ChatSeenStore(await SharedPreferences.getInstance());

  int lastSeen(int rideId) => _prefs.getInt(_key(rideId)) ?? 0;

  Future<void> setLastSeen(int rideId, int messageId) async {
    if (messageId <= lastSeen(rideId)) return;
    await _prefs.setInt(_key(rideId), messageId);
  }

  Future<void> forget(int rideId) => _prefs.remove(_key(rideId));

  Future<void> clearAll() async {
    final keys = _prefs.getKeys().where((key) => key.startsWith(_prefix));
    for (final key in keys.toList()) {
      await _prefs.remove(key);
    }
  }

  static const String _prefix = 'chat_seen_';

  static String _key(int rideId) => '$_prefix$rideId';
}
