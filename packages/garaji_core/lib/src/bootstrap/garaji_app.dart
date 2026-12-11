import 'package:flutter/material.dart';

import '../l10n/garaji_localization.dart';
import '../theme/garaji_theme.dart';
import '../widgets/states.dart';

class GarajiApp extends StatelessWidget {
  const GarajiApp({
    required this.routerConfig,
    required this.title,
    this.theme,
    this.darkTheme,
    this.themeMode = ThemeMode.system,
    this.isOffline = false,
    this.scaffoldMessengerKey,
    super.key,
  });

  final RouterConfig<Object> routerConfig;
  final String title;
  final ThemeData? theme;
  final ThemeData? darkTheme;
  final ThemeMode themeMode;

  final bool isOffline;

  final GlobalKey<ScaffoldMessengerState>? scaffoldMessengerKey;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: title,
      debugShowCheckedModeBanner: false,
      routerConfig: routerConfig,
      scaffoldMessengerKey: scaffoldMessengerKey,
      locale: GarajiLocalization.locale,
      supportedLocales: GarajiLocalization.supportedLocales,
      localizationsDelegates: GarajiLocalization.delegates,
      theme: theme ?? GarajiTheme.rider(),
      darkTheme: darkTheme ?? GarajiTheme.rider(brightness: Brightness.dark),
      themeMode: themeMode,
      builder: (context, child) {
        final body = child ?? const SizedBox.shrink();
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            children: [
              if (isOffline) const OfflineBanner(),
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: isOffline,
                  child: body,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
