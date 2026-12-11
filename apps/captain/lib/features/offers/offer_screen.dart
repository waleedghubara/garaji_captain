import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

class OfferScreen extends ConsumerStatefulWidget {
  const OfferScreen({
    required this.offer,
    required this.onAccept,
    required this.onReject,
    required this.onTimeout,
    this.accepting = false,
    super.key,
  });

  final Offer offer;
  final Future<void> Function() onAccept;
  final Future<void> Function() onReject;
  final VoidCallback onTimeout;

  final bool accepting;

  @override
  ConsumerState<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends ConsumerState<OfferScreen> {
  Timer? _ticker;
  late Duration _left;

  @override
  void initState() {
    super.initState();
    _left = _remaining();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final left = _remaining();
      setState(() => _left = left);
      if (left <= Duration.zero) {
        _ticker?.cancel();
        widget.onTimeout();
      }
    });
  }

  Duration _remaining() {
    final now = ref.read(serverClockProvider).now();
    final left = widget.offer.expiresAt.difference(now);
    return left.isNegative ? Duration.zero : left;
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final offer = widget.offer;
    final ride = offer.ride;
    final urgent = _left.inSeconds <= 10;

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              _Countdown(left: _left, urgent: urgent),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(GarajiSpacing.lg),
                  children: [
                    Row(
                      children: [
                        Text(
                          'طلب رحلة جديد',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(width: GarajiSpacing.sm),
                        if (ride.scheduledAt != null)
                          const Chip(label: Text('مجدولة')),
                      ],
                    ),
                    const SizedBox(height: GarajiSpacing.md),
                    _Row(
                      icon: Icons.route_outlined,
                      label: 'المسار',
                      value:
                          '${ride.fromGovernorate?.nameAr ?? ride.pickup.address}'
                          ' ← '
                          '${ride.toGovernorate?.nameAr ?? ride.dropoff.address}',
                    ),
                    _Row(
                      icon: Icons.directions_car_outlined,
                      label: 'نوع الرحلة',
                      value: ride.isSeatMode
                          ? 'مقاعد (${ride.seats} مقاعد${ride.frontSeat ? '، منها الأمامي' : ''})'
                          : 'سيارة كاملة',
                    ),
                    if (ride.tier != null)
                      _Row(
                        icon: Icons.workspace_premium_outlined,
                        label: 'الفئة',
                        value: ride.tier!.nameAr,
                      ),
                    if (ride.route != null)
                      _Row(
                        icon: Icons.straighten,
                        label: 'المسافة والمدة',
                        value:
                            '${(ride.route!.distanceM / 1000).toStringAsFixed(1)} كم'
                            ' · ${(ride.route!.durationS / 60).round()} دقيقة',
                      ),
                    _Row(
                      icon: Icons.payments_outlined,
                      label: 'طريقة الدفع',
                      value: ride.paymentMethod.isWallet ? 'محفظة' : 'نقدي',
                    ),
                    const Divider(height: GarajiSpacing.xl),
                    _Earnings(offer: offer),
                  ],
                ),
              ),
              _Actions(
                accepting: widget.accepting,
                onAccept: widget.onAccept,
                onReject: widget.onReject,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Countdown extends StatelessWidget {
  const _Countdown({required this.left, required this.urgent});

  final Duration left;
  final bool urgent;

  @override
  Widget build(BuildContext context) {
    final color = urgent
        ? Theme.of(context).colorScheme.error
        : Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      child: Column(
        children: [
          Text(
            '${left.inSeconds}',
            style: Theme.of(context)
                .textTheme
                .displayMedium
                ?.copyWith(color: color, fontWeight: FontWeight.w700),
          ),
          Text('ثانية', style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class _Earnings extends StatelessWidget {
  const _Earnings({required this.offer});

  final Offer offer;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _MoneyRow(label: 'سعر الرحلة', amount: offer.price),
        _MoneyRow(label: 'العمولة', amount: -offer.commissionAmount),
        const SizedBox(height: GarajiSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'صافي أرباحك',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              Money.iqd(offer.captainEarnings),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: context.palette.success,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MoneyRow extends StatelessWidget {
  const _MoneyRow({required this.label, required this.amount});

  final String label;
  final int amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: GarajiSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(Money.iqd(amount), style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label, style: Theme.of(context).textTheme.labelMedium),
      subtitle: Text(value, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({
    required this.accepting,
    required this.onAccept,
    required this.onReject,
  });

  final bool accepting;
  final Future<void> Function() onAccept;
  final Future<void> Function() onReject;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      child: Row(
        spacing: GarajiSpacing.sm,
        children: [
          Expanded(
            child: SecondaryButton(
              label: 'رفض',
              onPressed: accepting ? null : onReject,
            ),
          ),
          Expanded(
            flex: 2,
            child: PrimaryButton(
              label: 'قبول',
              loading: accepting,
              onPressed: accepting ? null : onAccept,
            ),
          ),
        ],
      ),
    );
  }
}
