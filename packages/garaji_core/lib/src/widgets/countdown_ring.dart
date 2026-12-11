import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/formats/dates.dart';
import '../theme/garaji_text.dart';
import '../theme/garaji_theme.dart';
import '../utils/server_clock.dart';

class CountdownRing extends StatefulWidget {
  const CountdownRing({
    required this.expiresAt,
    required this.clock,
    this.total,
    this.onExpired,
    this.size = 84,
    this.label,
    super.key,
  });

  final DateTime expiresAt;
  final ServerClock clock;

  final Duration? total;
  final VoidCallback? onExpired;
  final double size;
  final String? label;

  @override
  State<CountdownRing> createState() => _CountdownRingState();
}

class _CountdownRingState extends State<CountdownRing> {
  Timer? _timer;
  late Duration _remaining;
  late Duration _total;
  bool _expiredNotified = false;

  @override
  void initState() {
    super.initState();
    _remaining = widget.clock.remainingUntil(widget.expiresAt);
    _total = widget.total ??
        (_remaining > Duration.zero ? _remaining : const Duration(seconds: 1));
    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) => _tick());
  }

  @override
  void didUpdateWidget(CountdownRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.expiresAt != widget.expiresAt) {
      _expiredNotified = false;
      _remaining = widget.clock.remainingUntil(widget.expiresAt);
      _total = widget.total ??
          (_remaining > Duration.zero ? _remaining
                                      : const Duration(seconds: 1));
    }
  }

  void _tick() {
    if (!mounted) return;
    final next = widget.clock.remainingUntil(widget.expiresAt);
    setState(() => _remaining = next);
    if (next == Duration.zero && !_expiredNotified) {
      _expiredNotified = true;
      _timer?.cancel();
      widget.onExpired?.call();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = _total.inMilliseconds == 0
        ? 0.0
        : (_remaining.inMilliseconds / _total.inMilliseconds).clamp(0.0, 1.0);
    final urgent = _remaining.inSeconds <= 10;
    final color = urgent ? context.palette.error
                         : Theme.of(context).colorScheme.primary;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 6,
              backgroundColor: context.appSurfaceAlt,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                GarajiDates.countdown(_remaining),
                style: GarajiText.number.copyWith(color: color),
                textDirection: TextDirection.ltr,
              ),
              if (widget.label != null)
                Text(
                  widget.label!,
                  style: GarajiText.caption.copyWith(color: context.appMuted),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
