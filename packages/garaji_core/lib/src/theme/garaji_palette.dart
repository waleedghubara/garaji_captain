import 'package:flutter/material.dart';

import 'garaji_colors.dart';

@immutable
class GarajiPalette extends ThemeExtension<GarajiPalette> {
  const GarajiPalette({
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.statusActive,
    required this.statusSearching,
    required this.statusPending,
    required this.statusCompleted,
    required this.statusCancelled,
    required this.onStatus,
    required this.surfaceAlt,
    required this.muted,
    required this.hint,
    required this.border,
  });

  final Color accent;

  final Color onAccent;

  final Color accentSoft;

  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  final Color statusActive;
  final Color statusSearching;
  final Color statusPending;
  final Color statusCompleted;
  final Color statusCancelled;

  final Color onStatus;

  final Color surfaceAlt;
  final Color muted;

  final Color hint;
  final Color border;

  static const GarajiPalette brandLight = GarajiPalette(
    accent: GarajiColors.gold,
    onAccent: GarajiColors.ink,
    accentSoft: GarajiColors.goldSoft,
    success: GarajiColors.success,
    warning: GarajiColors.warning,
    error: GarajiColors.error,
    info: GarajiColors.info,
    statusActive: GarajiColors.statusActive,
    statusSearching: GarajiColors.statusSearching,
    statusPending: GarajiColors.statusPending,
    statusCompleted: GarajiColors.statusCompleted,
    statusCancelled: GarajiColors.statusCancelled,
    onStatus: Colors.white,
    surfaceAlt: GarajiColors.surfaceAlt,
    muted: GarajiColors.textSecondary,
    hint: GarajiColors.textLight,
    border: GarajiColors.border,
  );

  static const GarajiPalette brandDark = GarajiPalette(
    accent: GarajiColors.gold,
    onAccent: GarajiColors.ink,
    accentSoft: GarajiColors.goldSoft,
    success: GarajiColors.success,
    warning: GarajiColors.warning,
    error: GarajiColors.error,
    info: GarajiColors.info,
    statusActive: GarajiColors.statusActive,
    statusSearching: GarajiColors.statusSearching,
    statusPending: GarajiColors.statusPending,
    statusCompleted: GarajiColors.statusCompleted,
    statusCancelled: GarajiColors.statusCancelled,
    onStatus: Colors.white,
    surfaceAlt: GarajiColors.darkSurfaceAlt,
    muted: GarajiColors.darkTextSecondary,
    hint: GarajiColors.textLight,
    border: GarajiColors.darkBorder,
  );

  static const GarajiPalette monoLight = GarajiPalette(
    accent: GarajiColors.monoBlack,
    onAccent: GarajiColors.monoWhite,
    accentSoft: GarajiColors.monoSurfaceAlt,
    success: GarajiColors.monoText,
    warning: GarajiColors.monoText,
    error: GarajiColors.monoText,
    info: GarajiColors.monoText,
    statusActive: GarajiColors.monoText,
    statusSearching: GarajiColors.monoText,
    statusPending: GarajiColors.monoText,
    statusCompleted: GarajiColors.monoText,
    statusCancelled: GarajiColors.monoText,
    onStatus: GarajiColors.monoWhite,
    surfaceAlt: GarajiColors.monoSurfaceAlt,
    muted: GarajiColors.monoMuted,
    hint: GarajiColors.monoHint,
    border: GarajiColors.monoBorder,
  );

  static const GarajiPalette monoDark = GarajiPalette(
    accent: GarajiColors.monoWhite,
    onAccent: GarajiColors.monoBlack,
    accentSoft: GarajiColors.monoDarkSurfaceAlt,
    success: GarajiColors.monoDarkText,
    warning: GarajiColors.monoDarkText,
    error: GarajiColors.monoDarkText,
    info: GarajiColors.monoDarkText,
    statusActive: GarajiColors.monoDarkText,
    statusSearching: GarajiColors.monoDarkText,
    statusPending: GarajiColors.monoDarkText,
    statusCompleted: GarajiColors.monoDarkText,
    statusCancelled: GarajiColors.monoDarkText,
    onStatus: GarajiColors.monoBlack,
    surfaceAlt: GarajiColors.monoDarkSurfaceAlt,
    muted: GarajiColors.monoDarkMuted,
    hint: GarajiColors.monoDarkHint,
    border: GarajiColors.monoDarkBorder,
  );

  @override
  GarajiPalette copyWith({
    Color? accent,
    Color? onAccent,
    Color? accentSoft,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
    Color? statusActive,
    Color? statusSearching,
    Color? statusPending,
    Color? statusCompleted,
    Color? statusCancelled,
    Color? onStatus,
    Color? surfaceAlt,
    Color? muted,
    Color? hint,
    Color? border,
  }) =>
      GarajiPalette(
        accent: accent ?? this.accent,
        onAccent: onAccent ?? this.onAccent,
        accentSoft: accentSoft ?? this.accentSoft,
        success: success ?? this.success,
        warning: warning ?? this.warning,
        error: error ?? this.error,
        info: info ?? this.info,
        statusActive: statusActive ?? this.statusActive,
        statusSearching: statusSearching ?? this.statusSearching,
        statusPending: statusPending ?? this.statusPending,
        statusCompleted: statusCompleted ?? this.statusCompleted,
        statusCancelled: statusCancelled ?? this.statusCancelled,
        onStatus: onStatus ?? this.onStatus,
        surfaceAlt: surfaceAlt ?? this.surfaceAlt,
        muted: muted ?? this.muted,
        hint: hint ?? this.hint,
        border: border ?? this.border,
      );

  @override
  GarajiPalette lerp(GarajiPalette? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return GarajiPalette(
      accent: mix(accent, other.accent),
      onAccent: mix(onAccent, other.onAccent),
      accentSoft: mix(accentSoft, other.accentSoft),
      success: mix(success, other.success),
      warning: mix(warning, other.warning),
      error: mix(error, other.error),
      info: mix(info, other.info),
      statusActive: mix(statusActive, other.statusActive),
      statusSearching: mix(statusSearching, other.statusSearching),
      statusPending: mix(statusPending, other.statusPending),
      statusCompleted: mix(statusCompleted, other.statusCompleted),
      statusCancelled: mix(statusCancelled, other.statusCancelled),
      onStatus: mix(onStatus, other.onStatus),
      surfaceAlt: mix(surfaceAlt, other.surfaceAlt),
      muted: mix(muted, other.muted),
      hint: mix(hint, other.hint),
      border: mix(border, other.border),
    );
  }
}
