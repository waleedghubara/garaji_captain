import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'notification_platform.dart';
import 'notification_settings_provider.dart';
import 'notification_settings_store.dart';

final isAndroidProvider = Provider<bool>(
  (ref) => defaultTargetPlatform == TargetPlatform.android,
);

final notificationsEnabledProvider = FutureProvider.autoDispose<({bool app, bool offers})>(
  (ref) async {
    final platform = ref.read(notificationPlatformProvider);
    return (
      app: await platform.areNotificationsEnabled(),
      offers: await platform.isChannelEnabled(NotificationChannels.rideOffers),
    );
  },
);

class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  static const List<({String id, String name, String description})> channels = [
    (id: NotificationChannels.rideOffers, name: 'طلبات الرحلات', description: 'عروض الرحلات الواردة — أولوية قصوى'),
    (id: NotificationChannels.tripUpdates, name: 'تحديثات الرحلة', description: 'الإلغاء، انطلاق المقاعد، وطلبات البريد'),
    (id: NotificationChannels.general, name: 'عامة', description: 'المحفظة، حالة الحساب، ورسائل الإدارة'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(notificationSettingsProvider).value ?? const NotificationSettings();
    final enabled = ref.watch(notificationsEnabledProvider).value;
    final android = ref.watch(isAndroidProvider);
    final platform = ref.read(notificationPlatformProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('إعدادات الإشعارات')),
      body: ListView(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        children: [
          if (enabled != null && !enabled.app)
            _Warning(
              text: 'الإشعارات معطّلة — لن تصلك الطلبات',
              onOpen: platform.openAppNotificationSettings,
            )
          else if (enabled != null && !enabled.offers)
            _Warning(
              text: 'قناة طلبات الرحلات معطّلة — لن تصلك الطلبات',
              onOpen: () => platform.openChannelSettings(NotificationChannels.rideOffers),
            ),
          if (enabled != null && (!enabled.app || !enabled.offers))
            const SizedBox(height: GarajiSpacing.md),
          SwitchListTile(
            value: settings.repeatOfferRingtone,
            onChanged: (value) =>
                ref.read(notificationSettingsProvider.notifier).setRepeatOfferRingtone(value),
            title: const Text('تشغيل نغمة متكررة عند وصول طلب'),
            subtitle: const Text('تستمرّ النغمة ما دام العرض معروضاً حتى تقبل أو ترفض'),
            contentPadding: EdgeInsets.zero,
          ),
          const Divider(),
          Text('القنوات', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: GarajiSpacing.sm),
          for (final channel in channels)
            _ChannelRow(
              channel: channel,
              android: android,
              iosSound: settings.iosSounds[channel.id] ?? iosSoundForChannel(channel.id) ?? NotificationSounds.systemDefault,
              onPreview: () => platform.preview(
                android
                    ? channel.id
                    : (settings.iosSounds[channel.id] ?? iosSoundForChannel(channel.id) ?? channel.id),
              ),
              onChangeSound: android
                  ? () => platform.openChannelSettings(channel.id)
                  : null,
              onPickIosSound: (file) =>
                  ref.read(notificationSettingsProvider.notifier).setIosSound(channel.id, file),
            ),
          const SizedBox(height: GarajiSpacing.md),
          Text(
            android
                ? 'على أندرويد يُحدَّد صوت كل قناة من إعدادات النظام ولا يُغيَّر من داخل التطبيق.'
                : 'على iOS يسري الصوت المختار على إشعارات التطبيق المحلّيّة.',
            style: GarajiText.caption.copyWith(color: context.appMuted),
          ),
        ],
      ),
    );
  }
}

class _Warning extends StatelessWidget {
  const _Warning({required this.text, required this.onOpen});

  final String text;
  final Future<bool> Function() onOpen;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.palette.error.withValues(alpha: 0.10),
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.palette.error),
      ),
      child: Row(
        children: [
          Icon(Icons.notifications_off_outlined, color: context.palette.error),
          const SizedBox(width: GarajiSpacing.sm),
          Expanded(child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700))),
          TextButton(onPressed: onOpen, child: const Text('فتح الإعدادات')),
        ],
      ),
    );
  }
}

class _ChannelRow extends StatelessWidget {
  const _ChannelRow({
    required this.channel,
    required this.android,
    required this.iosSound,
    required this.onPreview,
    required this.onChangeSound,
    required this.onPickIosSound,
  });

  final ({String id, String name, String description}) channel;
  final bool android;
  final String iosSound;
  final Future<void> Function() onPreview;
  final Future<bool> Function()? onChangeSound;
  final ValueChanged<String> onPickIosSound;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: GarajiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: GarajiRadii.cardRadius,
        side: BorderSide(color: context.appBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(GarajiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(channel.name, style: Theme.of(context).textTheme.titleMedium),
            Text(channel.description, style: GarajiText.caption.copyWith(color: context.appMuted)),
            const SizedBox(height: GarajiSpacing.sm),
            if (!android)
              DropdownButtonFormField<String>(
                key: ValueKey('sound-${channel.id}'),
                initialValue: iosSound,
                decoration: const InputDecoration(labelText: 'الصوت'),
                items: [
                  for (final (file, label) in NotificationSounds.bundled)
                    DropdownMenuItem(value: file, child: Text(label)),
                ],
                onChanged: (value) {
                  if (value != null) onPickIosSound(value);
                },
              ),
            if (!android) const SizedBox(height: GarajiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onPreview,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('تجربة الصوت'),
                  ),
                ),
                if (onChangeSound != null) ...[
                  const SizedBox(width: GarajiSpacing.sm),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: onChangeSound,
                      icon: const Icon(Icons.settings_outlined),
                      label: const Text('تغيير الصوت'),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
