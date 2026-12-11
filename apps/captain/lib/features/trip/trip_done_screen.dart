import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';

class TripDoneCopy {
  const TripDoneCopy._();

  static const String title = 'الحمد لله على السلامة';
  static const String subtitle = 'وصلت الرحلة بأمان — شكراً لك';
  static const String home = 'الصفحة الرئيسية';
}

class TripDoneScreen extends StatefulWidget {
  const TripDoneScreen({super.key});

  @override
  State<TripDoneScreen> createState() => _TripDoneScreenState();
}

class _TripDoneScreenState extends State<TripDoneScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  @override
  void initState() {
    super.initState();
    unawaited(HapticFeedback.mediumImpact());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _controller.value = 1;
    } else if (!_controller.isAnimating && _controller.value == 0) {
      unawaited(_controller.forward());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goHome() => context.go(Routes.home);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    Animation<double> phase(double begin, double end, [Curve curve = Curves.easeOutCubic]) =>
        CurvedAnimation(parent: _controller, curve: Interval(begin, end, curve: curve));

    final text = phase(0.45, 0.8);
    final subtitle = phase(0.55, 0.9);
    final button = phase(0.7, 1);

    Widget rise(Animation<double> animation, Widget child) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, 0.25), end: Offset.zero).animate(animation),
            child: child,
          ),
        );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goHome();
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(GarajiSpacing.xl),
            child: Column(
              children: [
                const Spacer(),
                SizedBox.square(
                  dimension: 220,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) => CustomPaint(
                      painter: _ArrivalPainter(
                        progress: _controller.value,
                        color: scheme.primary,
                        onColor: scheme.onPrimary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: GarajiSpacing.xxl),
                rise(
                  text,
                  Text(
                    TripDoneCopy.title,
                    textAlign: TextAlign.center,
                    style: GarajiText.headline1.copyWith(color: context.appText),
                  ),
                ),
                const SizedBox(height: GarajiSpacing.sm),
                rise(
                  subtitle,
                  Text(
                    TripDoneCopy.subtitle,
                    textAlign: TextAlign.center,
                    style: GarajiText.body1.copyWith(color: context.appMuted),
                  ),
                ),
                const Spacer(),
                rise(
                  button,
                  SizedBox(
                    height: 56,
                    child: PrimaryButton(
                      label: TripDoneCopy.home,
                      icon: Icons.home_rounded,
                      onPressed: () async => _goHome(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ArrivalPainter extends CustomPainter {
  _ArrivalPainter({required this.progress, required this.color, required this.onColor});

  final double progress;
  final Color color;
  final Color onColor;

  static double _interval(double t, double begin, double end) =>
      ((t - begin) / (end - begin)).clamp(0.0, 1.0);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide * 0.28;

    for (final (begin, end) in const [(0.2, 0.75), (0.35, 0.95)]) {
      final t = _interval(progress, begin, end);
      if (t <= 0 || t >= 1) continue;
      final eased = Curves.easeOut.transform(t);
      canvas.drawCircle(
        center,
        radius * (1 + eased * 0.75),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3 * (1 - eased) + 0.5
          ..color = color.withValues(alpha: 0.45 * (1 - eased)),
      );
    }

    final burst = _interval(progress, 0.3, 0.85);
    if (burst > 0 && burst < 1) {
      final eased = Curves.easeOutCubic.transform(burst);
      for (var i = 0; i < 10; i++) {
        final angle = (i / 10) * 2 * math.pi - math.pi / 2;
        final distance = radius * (1.15 + eased * 0.85);
        canvas.drawCircle(
          center + Offset(math.cos(angle), math.sin(angle)) * distance,
          (i.isEven ? 4.5 : 3) * (1 - eased * 0.6),
          Paint()..color = color.withValues(alpha: 1 - eased),
        );
      }
    }

    final pop = _interval(progress, 0, 0.35);
    final scale = pop == 0 ? 0.0 : Curves.elasticOut.transform(pop).clamp(0.0, 1.2);
    if (scale > 0) {
      canvas.drawCircle(center, radius * scale, Paint()..color = color);
    }

    final draw = _interval(progress, 0.28, 0.6);
    if (draw > 0) {
      final check = Path()
        ..moveTo(center.dx - radius * 0.42, center.dy + radius * 0.02)
        ..lineTo(center.dx - radius * 0.12, center.dy + radius * 0.32)
        ..lineTo(center.dx + radius * 0.45, center.dy - radius * 0.3);
      final metric = check.computeMetrics().first;
      canvas.drawPath(
        metric.extractPath(0, metric.length * Curves.easeInOut.transform(draw)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = radius * 0.14
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = onColor,
      );
    }
  }

  @override
  bool shouldRepaint(_ArrivalPainter old) =>
      old.progress != progress || old.color != color || old.onColor != onColor;
}
