import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../home/captain_status_provider.dart';

enum OemBrand { xiaomi, samsung }

class OemHint {
  const OemHint({required this.brand, required this.titleAr, required this.stepsAr});

  final OemBrand brand;
  final String titleAr;
  final List<String> stepsAr;
}

class BatteryHintPolicy {
  const BatteryHintPolicy._();

  static const OemHint xiaomi = OemHint(
    brand: OemBrand.xiaomi,
    titleAr: 'هاتفك Xiaomi/Redmi قد يُوقف الاتصال في الخلفية',
    stepsAr: [
      'الإعدادات → التطبيقات → إدارة التطبيقات → كابتن گراجي.',
      'فعّل «التشغيل التلقائي».',
      'موفّر البطارية → اختر «بلا قيود».',
    ],
  );

  static const OemHint samsung = OemHint(
    brand: OemBrand.samsung,
    titleAr: 'هاتفك Samsung قد يُنيم التطبيق في الخلفية',
    stepsAr: [
      'الإعدادات → البطارية → حدود استخدام الخلفية.',
      'أخرِج كابتن گراجي من «التطبيقات النائمة».',
      'في معلومات التطبيق → البطارية اختر «غير مقيّد».',
    ],
  );

  static OemHint? forManufacturer(String? manufacturer) {
    final name = (manufacturer ?? '').trim().toLowerCase();
    if (name.isEmpty) return null;
    if (name.contains('xiaomi') || name.contains('redmi') || name.contains('poco')) {
      return xiaomi;
    }
    if (name.contains('samsung')) return samsung;
    return null;
  }
}

class BatteryHintStore {
  const BatteryHintStore(this._prefs);

  final SharedPreferences _prefs;

  static Future<BatteryHintStore> open() async =>
      BatteryHintStore(await SharedPreferences.getInstance());

  static const String key = 'battery_hint.shown';

  bool get shown => _prefs.getBool(key) ?? false;

  Future<void> markShown() => _prefs.setBool(key, true);
}

final batteryHintStoreOpenerProvider =
    Provider<Future<BatteryHintStore> Function()>((ref) => BatteryHintStore.open);

final deviceManufacturerProvider = FutureProvider<String?>((ref) async {
  if (kIsWeb || !Platform.isAndroid) return null;
  try {
    return (await DeviceInfoPlugin().androidInfo).manufacturer;
  } catch (_) {
    return null;
  }
});

class BatteryHintHost extends ConsumerStatefulWidget {
  const BatteryHintHost({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<BatteryHintHost> createState() => _BatteryHintHostState();
}

class _BatteryHintHostState extends ConsumerState<BatteryHintHost> {
  bool _checking = false;

  Future<void> _maybeShow() async {
    if (_checking) return;
    _checking = true;
    try {
      final hint = BatteryHintPolicy.forManufacturer(
        await ref.read(deviceManufacturerProvider.future),
      );
      if (hint == null || !mounted) return;
      final store = await ref.read(batteryHintStoreOpenerProvider)();
      if (store.shown || !mounted) return;
      await store.markShown();
      if (!mounted) return;
      unawaited(showBatteryHintSheet(context, hint));
    } catch (_) {
    } finally {
      _checking = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      captainStatusProvider.select((status) => status.value?.isOnline ?? false),
      (previous, next) {
        if (next && !(previous ?? false)) unawaited(_maybeShow());
      },
    );
    return widget.child;
  }
}

Future<void> showBatteryHintSheet(BuildContext context, OemHint hint) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => BottomSheetScaffold(
        title: hint.titleAr,
        actions: [
          PrimaryButton(
            label: 'فهمت',
            onPressed: () async => Navigator.of(context).pop(),
          ),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'لتصلك الطلبات والتطبيق في الخلفية، افعل مرّةً واحدة:',
              style: GarajiText.body2.copyWith(color: context.appMuted),
            ),
            const SizedBox(height: GarajiSpacing.sm),
            for (final (index, step) in hint.stepsAr.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: GarajiSpacing.xs),
                child: Text('${index + 1}. $step', style: GarajiText.body1),
              ),
          ],
        ),
      ),
    );
