import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'notification_settings_store.dart';

typedef OpenNotificationSettings = Future<NotificationSettingsStore> Function();

final notificationSettingsStoreOpenerProvider =
    Provider<OpenNotificationSettings>((ref) => NotificationSettingsStore.open);

class NotificationSettingsNotifier extends AsyncNotifier<NotificationSettings> {
  @override
  Future<NotificationSettings> build() async {
    final store = await ref.read(notificationSettingsStoreOpenerProvider)();
    return store.read();
  }

  Future<void> setRepeatOfferRingtone(bool enabled) =>
      _save((current) => current.copyWith(repeatOfferRingtone: enabled));

  Future<void> setIosSound(String channelId, String file) => _save(
        (current) => current.copyWith(iosSounds: {...current.iosSounds, channelId: file}),
      );

  Future<void> _save(NotificationSettings Function(NotificationSettings) change) async {
    final next = change(state.value ?? const NotificationSettings());
    state = AsyncValue.data(next);
    final store = await ref.read(notificationSettingsStoreOpenerProvider)();
    await store.write(next);
  }
}

final notificationSettingsProvider =
    AsyncNotifierProvider<NotificationSettingsNotifier, NotificationSettings>(
  NotificationSettingsNotifier.new,
);
