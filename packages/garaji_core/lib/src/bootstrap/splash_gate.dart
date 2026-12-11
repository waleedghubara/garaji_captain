import 'package:flutter/material.dart';

import '../l10n/garaji_localization.dart';
import '../l10n/strings/common.dart';
import '../theme/garaji_text.dart';
import '../theme/garaji_theme.dart';
import '../widgets/states.dart';
import 'bootstrap_controller.dart';
import 'bootstrap_state.dart';
import 'update_required_screen.dart';

class SplashGate extends StatelessWidget {
  const SplashGate({
    required this.controller,
    required this.builder,
    this.logo,
    this.theme,
    this.darkTheme,
    super.key,
  });

  final BootstrapController controller;
  final WidgetBuilder builder;
  final Widget? logo;

  final ThemeData? theme;
  final ThemeData? darkTheme;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final state = controller.state;
        return switch (state) {
          BootstrapLoading() => _shell(_Splash(logo: logo)),
          BootstrapForceUpdate(:final info) =>
            _shell(UpdateRequiredScreen(info: info)),
          BootstrapFailed(:final error) => _shell(
              Scaffold(
                body: ErrorView(error: error, onRetry: controller.retry),
              ),
            ),
          BootstrapReady() => builder(context),
        };
      },
    );
  }

  Widget _shell(Widget child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: GarajiLocalization.locale,
        supportedLocales: GarajiLocalization.supportedLocales,
        localizationsDelegates: GarajiLocalization.delegates,
        theme: theme ?? GarajiTheme.rider(),
        darkTheme: darkTheme ?? GarajiTheme.rider(brightness: Brightness.dark),
        home: Directionality(textDirection: TextDirection.rtl, child: child),
      );
}

class _Splash extends StatelessWidget {
  const _Splash({this.logo});

  final Widget? logo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            logo ??
                Icon(
                  Icons.local_taxi_rounded,
                  size: 72,
                  color: Theme.of(context).colorScheme.primary,
                ),
            const SizedBox(height: GarajiSpacing.xxl),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
            const SizedBox(height: GarajiSpacing.lg),
            Text(
              GarajiStrings.loading,
              style: GarajiText.body2.copyWith(color: context.appMuted),
            ),
          ],
        ),
      ),
    );
  }
}
