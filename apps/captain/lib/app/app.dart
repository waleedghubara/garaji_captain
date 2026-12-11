import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../features/offers/offer_ringtone.dart';
import '../push/push_bootstrap.dart';
import 'brand.dart';
import 'messenger_provider.dart';
import 'router.dart';
import 'session_teardown.dart';
import 'theme_mode_provider.dart';

class CaptainApp extends ConsumerStatefulWidget {
  const CaptainApp({super.key});

  @override
  ConsumerState<CaptainApp> createState() => _CaptainAppState();
}

class _CaptainAppState extends ConsumerState<CaptainApp> {
  GlobalKey<ScaffoldMessengerState> get _messenger => ref.read(rootMessengerKeyProvider);

  @override
  void initState() {
    super.initState();
    final bootstrap = ref.read(bootstrapControllerProvider);
    bootstrap.reset();
    final warm = ref.read(sessionGenerationProvider) > 0;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await bootstrap.run(warm: warm);
      if (mounted) _showSessionNotice();
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    return SplashGate(
      controller: ref.watch(bootstrapControllerProvider),
      logo: const GarajiBrandMark(image: AssetImage(CaptainBrand.logo), semanticLabel: GarajiStrings.appNameCaptain),
      theme: GarajiTheme.captain(),
      darkTheme: GarajiTheme.captain(brightness: Brightness.dark),
      builder: (context) => PushBootstrap(
        child: OfferRingtoneController(
          child: GarajiApp(
            title: 'Garagi Captain',
            routerConfig: router,
            theme: GarajiTheme.captain(),
            darkTheme: GarajiTheme.captain(brightness: Brightness.dark),
            themeMode: ref.watch(themeModeProvider),
            scaffoldMessengerKey: _messenger,
          ),
        ),
      ),
    );
  }

  void _showSessionNotice() {
    final notice = ref.read(sessionEndedNoticeProvider);
    if (notice == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _messenger.currentState?.showSnackBar(SnackBar(content: Text(notice)));
    });
  }
}
