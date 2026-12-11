import 'package:flutter/material.dart';

import '../api/api_exception.dart';
import '../api/error_codes.dart';
import '../l10n/strings/common.dart';
import '../l10n/strings/errors.dart';
import '../theme/garaji_text.dart';
import '../theme/garaji_theme.dart';
import 'buttons.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    this.message,
    this.icon = Icons.inbox_outlined,
    this.action,
    super.key,
  });

  final String title;
  final String? message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GarajiSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: context.appMuted),
            const SizedBox(height: GarajiSpacing.lg),
            Text(
              title,
              style: GarajiText.headline3.copyWith(color: context.appText),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: GarajiSpacing.sm),
              Text(
                message!,
                style: GarajiText.body2.copyWith(color: context.appMuted),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: GarajiSpacing.xl),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

class ErrorView extends StatelessWidget {
  const ErrorView({required this.error, this.onRetry, super.key});

  final Object error;
  final Future<void> Function()? onRetry;

  static String messageFor(Object error) {
    if (error is! ApiException) return ErrorStrings.unknown;

    final server = error.messageAr.trim();
    final code = error.errorCode;
    var base = code != null && ErrorStrings.localTextWins.contains(code)
        ? ErrorStrings.of(code)
        : (_hasArabic(server) ? server : ErrorStrings.of(code));

    if (code == ErrorCodes.validation) {
      final field = error.firstFieldError?.trim();
      if (field != null && _hasArabic(field) && field != base) {
        base = base == ErrorStrings.byCode[ErrorCodes.validation]
            ? field
            : '$base: $field';
      }
    }

    if (code == ErrorCodes.rateLimited) {
      final seconds = error.retryAfter?.inSeconds ?? 0;
      if (seconds > 0) base = 'محاولات كثيرة، حاول ${afterSeconds(seconds)}';
    }

    return base;
  }

  static bool _hasArabic(String text) =>
      RegExp(r'[\u0600-\u06FF]').hasMatch(text);

  static String afterSeconds(int seconds) {
    if (seconds < 60) return 'بعد ${_count(seconds, 'ثانية', 'ثانيتين', 'ثوانٍ')}';
    final minutes = (seconds / 60).ceil();
    return 'بعد ${_count(minutes, 'دقيقة', 'دقيقتين', 'دقائق')}';
  }

  static String _count(int n, String one, String two, String few) => switch (n) {
        1 => one,
        2 => two,
        >= 3 && <= 10 => '$n $few',
        _ => '$n $one',
      };

  static IconData _iconFor(Object error) {
    if (error is ApiException && error.isNetwork) return Icons.wifi_off_rounded;
    return Icons.error_outline_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: _iconFor(error),
      title: messageFor(error),
      action: onRetry == null
          ? null
          : SizedBox(
              width: 200,
              child: PrimaryButton(
                label: GarajiStrings.retry,
                onPressed: onRetry,
              ),
            ),
    );
  }
}

class SkeletonList extends StatelessWidget {
  const SkeletonList({this.itemCount = 4, this.itemHeight = 84, super.key});

  final int itemCount;
  final double itemHeight;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: GarajiSpacing.md),
      itemBuilder: (_, _) => Container(
        height: itemHeight,
        decoration: BoxDecoration(
          color: context.appSurfaceAlt,
          borderRadius: GarajiRadii.cardRadius,
        ),
      ),
    );
  }
}

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({this.message = GarajiStrings.offlineBanner, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.palette.warning,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: GarajiSpacing.lg,
            vertical: GarajiSpacing.sm,
          ),
          child: Row(
            children: [
              Icon(Icons.wifi_off_rounded, size: 18, color: context.palette.onStatus),
              const SizedBox(width: GarajiSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: GarajiText.body2.copyWith(color: context.palette.onStatus),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({required this.visible, required this.child, super.key});

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (visible)
          const ColoredBox(
            color: Color(0x66000000),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
  }
}
