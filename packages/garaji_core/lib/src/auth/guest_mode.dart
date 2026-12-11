import 'package:shared_preferences/shared_preferences.dart';

class GuestMode {
  GuestMode(this._prefs);

  final SharedPreferences _prefs;
  static const String _key = 'is_guest_session';

  bool get isGuest => _prefs.getBool(_key) ?? false;

  Future<void> enter() => _prefs.setBool(_key, true);

  Future<void> exit() => _prefs.remove(_key);
}
