import 'package:flutter/material.dart';

import 'garaji_colors.dart';
import 'garaji_palette.dart';
import 'garaji_text.dart';

class GarajiTheme {
  const GarajiTheme._();

  static ThemeData rider({Brightness brightness = Brightness.light}) =>
      _build(_Tokens.brand(brightness, primary: GarajiColors.gold));

  static ThemeData captain({Brightness brightness = Brightness.light}) =>
      _build(_Tokens.mono(brightness));

  static ThemeData light() => rider();
  static ThemeData dark() => rider(brightness: Brightness.dark);

  static ThemeData _build(_Tokens t) {
    final isDark = t.brightness == Brightness.dark;

    final scheme = ColorScheme(
      brightness: t.brightness,
      primary: t.primary,
      onPrimary: t.onPrimary,
      secondary: t.secondary,
      onSecondary: t.onSecondary,
      error: t.error,
      onError: t.onError,
      surface: t.surface,
      onSurface: t.onSurface,
    );

    final textTheme = TextTheme(
      displaySmall: GarajiText.headline1.copyWith(color: t.onSurface),
      headlineMedium: GarajiText.headline2.copyWith(color: t.onSurface),
      titleLarge: GarajiText.headline3.copyWith(color: t.onSurface),
      bodyLarge: GarajiText.body1.copyWith(color: t.onSurface),
      bodyMedium: GarajiText.body2.copyWith(color: t.muted),
      labelLarge: GarajiText.button.copyWith(color: t.onSurface),
      bodySmall: GarajiText.caption.copyWith(color: t.muted),
    );

    final fill = t.fill;
    const buttonShape = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(GarajiRadii.button)));
    const buttonSize = Size.fromHeight(GarajiSizes.buttonHeight);
    final buttonText = GarajiText.button.copyWith(fontWeight: FontWeight.w700);
    OutlineInputBorder inputBorder(Color color, {double width = 1}) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(GarajiRadii.button),
          borderSide: BorderSide(color: color, width: width),
        );

    final nav = t.nav;

    return ThemeData(
      useMaterial3: true,
      brightness: t.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: t.background,
      fontFamily: GarajiText.family,
      textTheme: textTheme,
      extensions: [t.palette],
      dividerColor: t.divider,
      dividerTheme: DividerThemeData(
        color: t.divider,
        thickness: 1,
        space: 1,
      ),
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: t.surface,
        foregroundColor: t.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        titleTextStyle: GarajiText.headline3.copyWith(color: t.onSurface, fontWeight: FontWeight.w700),
      ),
      cardTheme: CardThemeData(
        color: t.surface,
        elevation: isDark ? 0 : 2,
        shadowColor: Colors.black.withValues(alpha: 0.08),
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: GarajiRadii.cardRadius,
          side: isDark ? BorderSide(color: t.border) : BorderSide.none,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: t.primary,
          foregroundColor: t.onPrimary,
          disabledBackgroundColor: fill,
          disabledForegroundColor: t.muted,
          elevation: 0,
          shadowColor: Colors.transparent,
          minimumSize: buttonSize,
          padding: const EdgeInsets.symmetric(horizontal: GarajiSpacing.lg),
          textStyle: buttonText,
          shape: buttonShape,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: t.primary,
          foregroundColor: t.onPrimary,
          disabledBackgroundColor: fill,
          disabledForegroundColor: t.muted,
          minimumSize: const Size(64, GarajiSizes.buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: GarajiSpacing.lg),
          textStyle: buttonText,
          shape: buttonShape,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: fill,
          foregroundColor: t.onSurface,
          disabledForegroundColor: t.muted,
          minimumSize: buttonSize,
          padding: const EdgeInsets.symmetric(horizontal: GarajiSpacing.lg),
          side: BorderSide.none,
          textStyle: buttonText,
          shape: buttonShape,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: t.link,
          textStyle: buttonText,
          shape: buttonShape,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: t.surface,
        foregroundColor: t.onSurface,
        elevation: 3,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(GarajiRadii.button))),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: GarajiSpacing.lg,
          vertical: GarajiSpacing.lg,
        ),
        hintStyle: GarajiText.body1.copyWith(color: t.hint),
        border: inputBorder(Colors.transparent),
        enabledBorder: inputBorder(Colors.transparent),
        disabledBorder: inputBorder(Colors.transparent),
        focusedBorder: inputBorder(t.primary, width: 1.6),
        errorBorder: inputBorder(t.error),
        focusedErrorBorder: inputBorder(t.error, width: 1.6),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: t.onSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: GarajiSpacing.lg),
        minVerticalPadding: GarajiSpacing.sm,
        titleTextStyle: GarajiText.body1.copyWith(color: t.onSurface, fontWeight: FontWeight.w600),
        subtitleTextStyle: GarajiText.caption.copyWith(color: t.muted),
      ),
      navigationBarTheme: nav == null
          ? NavigationBarThemeData(
              backgroundColor: t.surface,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              height: 72,
              labelTextStyle: WidgetStateProperty.resolveWith(
                (states) => GarajiText.caption.copyWith(
                  color: states.contains(WidgetState.selected) ? t.onSurface : t.muted,
                  fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            )
          : NavigationBarThemeData(
              backgroundColor: nav.background,
              surfaceTintColor: Colors.transparent,
              indicatorColor: nav.indicator,
              elevation: 0,
              height: 76,
              iconTheme: WidgetStateProperty.resolveWith(
                (states) => IconThemeData(
                  color: states.contains(WidgetState.selected) ? nav.selectedIcon : nav.unselected,
                ),
              ),
              labelTextStyle: WidgetStateProperty.resolveWith(
                (states) => GarajiText.caption.copyWith(
                  color: states.contains(WidgetState.selected) ? nav.selectedLabel : nav.unselected,
                  fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: t.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: GarajiRadii.sheetRadius,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: t.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(GarajiRadii.lg))),
        titleTextStyle: GarajiText.headline3.copyWith(color: t.onSurface, fontWeight: FontWeight.w700),
        contentTextStyle: GarajiText.body1.copyWith(color: t.muted),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: fill,
        selectedColor: t.primary,
        secondarySelectedColor: t.primary,
        checkmarkColor: t.onPrimary,
        labelStyle: GarajiText.caption.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected) ? t.onPrimary : t.onSurface,
          ),
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: GarajiText.caption.copyWith(color: t.onPrimary, fontWeight: FontWeight.w600),
        side: BorderSide.none,
        shape: const StadiumBorder(),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: const CircleBorder(),
        side: BorderSide(color: t.muted, width: 1.5),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: t.primary),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: t.snackBackground,
        contentTextStyle: GarajiText.body1.copyWith(color: t.snackForeground),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GarajiRadii.button),
        ),
      ),
    );
  }
}

class _NavTokens {
  const _NavTokens({
    required this.background,
    required this.indicator,
    required this.selectedIcon,
    required this.selectedLabel,
    required this.unselected,
  });

  final Color background;
  final Color indicator;
  final Color selectedIcon;
  final Color selectedLabel;
  final Color unselected;
}

class _Tokens {
  const _Tokens({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.fill,
    required this.onSurface,
    required this.muted,
    required this.hint,
    required this.border,
    required this.divider,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.error,
    required this.onError,
    required this.link,
    required this.snackBackground,
    required this.snackForeground,
    required this.palette,
    this.nav,
  });

  factory _Tokens.brand(Brightness brightness, {required Color primary}) {
    final isDark = brightness == Brightness.dark;
    return _Tokens(
      brightness: brightness,
      background: isDark ? GarajiColors.darkBackground : GarajiColors.background,
      surface: isDark ? GarajiColors.darkSurface : GarajiColors.surface,
      fill: isDark ? GarajiColors.darkSurfaceAlt : GarajiColors.surfaceAlt,
      onSurface: isDark ? GarajiColors.darkTextPrimary : GarajiColors.textPrimary,
      muted: isDark ? GarajiColors.darkTextSecondary : GarajiColors.textSecondary,
      hint: GarajiColors.textLight,
      border: isDark ? GarajiColors.darkBorder : GarajiColors.border,
      divider: isDark ? GarajiColors.darkBorder : GarajiColors.divider,
      primary: primary,
      onPrimary: GarajiColors.ink,
      secondary: GarajiColors.navy,
      onSecondary: Colors.white,
      error: GarajiColors.error,
      onError: Colors.white,
      link: isDark ? primary : GarajiColors.goldDark,
      snackBackground: isDark ? GarajiColors.darkSurfaceAlt : GarajiColors.inkSoft,
      snackForeground: Colors.white,
      palette: isDark ? GarajiPalette.brandDark : GarajiPalette.brandLight,
    );
  }

  factory _Tokens.mono(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final text = isDark ? GarajiColors.monoDarkText : GarajiColors.monoText;
    final ink = isDark ? GarajiColors.monoWhite : GarajiColors.monoBlack;
    final onInk = isDark ? GarajiColors.monoBlack : GarajiColors.monoWhite;
    return _Tokens(
      brightness: brightness,
      background: isDark ? GarajiColors.monoBlack : GarajiColors.monoWhite,
      surface: isDark ? GarajiColors.monoDarkSurface : GarajiColors.monoWhite,
      fill: isDark ? GarajiColors.monoDarkSurfaceAlt : GarajiColors.monoSurfaceAlt,
      onSurface: text,
      muted: isDark ? GarajiColors.monoDarkMuted : GarajiColors.monoMuted,
      hint: isDark ? GarajiColors.monoDarkHint : GarajiColors.monoHint,
      border: isDark ? GarajiColors.monoDarkBorder : GarajiColors.monoBorder,
      divider: isDark ? GarajiColors.monoDarkBorder : GarajiColors.monoDivider,
      primary: ink,
      onPrimary: onInk,
      secondary: text,
      onSecondary: onInk,
      error: text,
      onError: onInk,
      link: text,
      snackBackground: isDark ? GarajiColors.monoDarkSnack : GarajiColors.monoText,
      snackForeground: GarajiColors.monoWhite,
      palette: isDark ? GarajiPalette.monoDark : GarajiPalette.monoLight,
      nav: _NavTokens(
        background: isDark ? GarajiColors.monoDarkSurface : GarajiColors.monoBlack,
        indicator: GarajiColors.monoWhite,
        selectedIcon: GarajiColors.monoBlack,
        selectedLabel: GarajiColors.monoWhite,
        unselected: isDark ? GarajiColors.monoDarkMuted : GarajiColors.monoHint,
      ),
    );
  }

  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color fill;
  final Color onSurface;
  final Color muted;
  final Color hint;
  final Color border;
  final Color divider;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color error;
  final Color onError;
  final Color link;
  final Color snackBackground;
  final Color snackForeground;
  final GarajiPalette palette;
  final _NavTokens? nav;
}

extension GarajiThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  GarajiPalette get palette =>
      Theme.of(this).extension<GarajiPalette>() ??
      (isDark ? GarajiPalette.brandDark : GarajiPalette.brandLight);

  Color get appBg => Theme.of(this).scaffoldBackgroundColor;
  Color get appSurface => Theme.of(this).colorScheme.surface;
  Color get appSurfaceAlt => palette.surfaceAlt;
  Color get appText => Theme.of(this).colorScheme.onSurface;
  Color get appMuted => palette.muted;
  Color get appBorder => palette.border;
  Color get appDivider => Theme.of(this).dividerColor;
}
