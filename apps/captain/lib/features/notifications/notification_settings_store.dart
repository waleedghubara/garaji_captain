import 'package:garaji_core/garaji_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationSounds {
  const NotificationSounds._();

  static const String systemDefault = 'default';

  static const List<(String, String)> bundled = [
    ('ride_offer.caf', 'نغمة الطلبات'),
    ('trip_update.caf', 'نغمة التحديثات'),
    ('general.caf', 'النغمة العامّة'),
    (systemDefault, 'صوت النظام'),
  ];

  static String labelOf(String file) =>
      bundled.firstWhere((s) => s.$1 == file, orElse: () => (file, file)).$2;

  static String? assetFor(String fileOrChannel) => switch (fileOrChannel) {
        'ride_offer.caf' || NotificationChannels.rideOffers => 'assets/sounds/ride_offer.wav',
        'trip_update.caf' || NotificationChannels.tripUpdates => 'assets/sounds/trip_update.wav',
        'general.caf' || NotificationChannels.general => 'assets/sounds/general.wav',
        _ => null,
      };
}

class NotificationSettings {
  const NotificationSettings({
    this.repeatOfferRingtone = true,
    this.iosSounds = const {},
  });

  final bool repeatOfferRingtone;

  final Map<String, String> iosSounds;

  String? iosSoundFor(String channelId) {
    final chosen = iosSounds[channelId] ?? iosSoundForChannel(channelId);
    return chosen == NotificationSounds.systemDefault ? null : chosen;
  }

  NotificationSettings copyWith({bool? repeatOfferRingtone, Map<String, String>? iosSounds}) =>
      NotificationSettings(
        repeatOfferRingtone: repeatOfferRingtone ?? this.repeatOfferRingtone,
        iosSounds: iosSounds ?? this.iosSounds,
      );
}

class NotificationSettingsStore {
  const NotificationSettingsStore(this._prefs);

  final SharedPreferences _prefs;

  static Future<NotificationSettingsStore> open() async =>
      NotificationSettingsStore(await SharedPreferences.getInstance());

  static const String repeatKey = 'notif.repeat_offer';
  static const String _soundPrefix = 'notif.ios_sound.';

  NotificationSettings read() => NotificationSettings(
        repeatOfferRingtone: _prefs.getBool(repeatKey) ?? true,
        iosSounds: {
          for (final channel in const [
            NotificationChannels.rideOffers,
            NotificationChannels.tripUpdates,
            NotificationChannels.general,
          ])
            channel: ?_prefs.getString('$_soundPrefix$channel'),
        },
      );

  Future<void> write(NotificationSettings settings) async {
    await _prefs.setBool(repeatKey, settings.repeatOfferRingtone);
    for (final entry in settings.iosSounds.entries) {
      await _prefs.setString('$_soundPrefix${entry.key}', entry.value);
    }
  }
}
