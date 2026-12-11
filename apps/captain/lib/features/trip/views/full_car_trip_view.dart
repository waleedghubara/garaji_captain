import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../home/captain_status_provider.dart';
import '../trip_actions.dart';
import '../trip_session_provider.dart';
import '../widgets/rider_panel.dart';
import '../widgets/trip_layout.dart';
import '../widgets/trip_map.dart';

class FullCarTripView extends ConsumerWidget {
  const FullCarTripView({
    required this.session,
    required this.onAction,
    this.tileProvider,
    super.key,
  });

  final TripSession session;
  final Future<void> Function(TripAction action, int rideId) onAction;

  final TileProvider? tileProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = session.trip;
    if (trip.rides.isEmpty) {
      return const SafeArea(
        child: EmptyState(
          title: 'لا يوجد حجز في هذه الرحلة',
          icon: Icons.error_outline,
        ),
      );
    }

    final entry = trip.rides.first;
    final ride = entry.ride;
    final status = ref.watch(captainStatusProvider).value;
    final here = (status?.lat != null && status?.lng != null)
        ? GeoPoint(lat: status!.lat!, lng: status.lng!)
        : null;

    return TripLayout(
      map: TripMap(
        pickups: [entry.pickup ?? ride.pickup],
        dropoff: ride.dropoff,
        captain: here,
        route: ride.route?.polyline,
        tileProvider: tileProvider,
      ),
      top: [
        FloatingCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Headline(status: entry.status, scheduledAt: ride.scheduledAt),
              if (trip.tier != null) ...[
                const SizedBox(height: GarajiSpacing.xs),
                Row(
                  children: [
                    Icon(Icons.workspace_premium_outlined, size: 16, color: context.appMuted),
                    const SizedBox(width: GarajiSpacing.xs),
                    Text(
                      'فئة ${trip.tier!.nameAr}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: context.appMuted,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: GarajiSpacing.sm),
              _RouteSummary(ride: ride),
            ],
          ),
        ),
      ],
      bottom: [
        FloatingCard(
          child: RiderPanel(
            entry: entry,
            tripId: trip.id,
            bar: TripActions.forFullCar(trip),
            busy: session.busy,
            onAction: (action) => onAction(action, entry.rideId),
          ),
        ),
        FloatingCard(
          padding: const EdgeInsets.symmetric(
            horizontal: GarajiSpacing.lg,
            vertical: GarajiSpacing.md,
          ),
          child: PaymentBadge(ride: ride),
        ),
      ],
    );
  }
}

class _Headline extends StatelessWidget {
  const _Headline({required this.status, required this.scheduledAt});

  final RideStatus status;
  final DateTime? scheduledAt;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            StatusLabels.rideForCaptain(status),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        if (scheduledAt != null)
          Chip(
            avatar: const Icon(Icons.event, size: 16),
            label: Text(GarajiDates.full(scheduledAt!)),
          ),
      ],
    );
  }
}

class _RouteSummary extends StatelessWidget {
  const _RouteSummary({required this.ride});

  final Ride ride;

  @override
  Widget build(BuildContext context) {
    final route = ride.route;

    return Column(
      children: [
        _Line(
          icon: Icons.trip_origin,
          color: context.palette.success,
          text: ride.pickup.address ?? ride.fromGovernorate?.nameAr ?? '—',
        ),
        _Line(
          icon: Icons.place,
          color: context.palette.error,
          text: ride.dropoff.address ?? ride.toGovernorate?.nameAr ?? '—',
        ),
        if (route != null)
          _Line(
            icon: Icons.straighten,
            color: context.appMuted,
            text: '${(route.distanceM / 1000).toStringAsFixed(1)} كم'
                ' · ${(route.durationS / 60).round()} دقيقة',
          ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: GarajiSpacing.xs),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: GarajiSpacing.sm),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}

class PaymentBadge extends StatelessWidget {
  const PaymentBadge({required this.ride, super.key});

  final Ride ride;

  @override
  Widget build(BuildContext context) {
    final isWallet = ride.paymentMethod.isWallet;
    final color = isWallet ? context.palette.info : context.palette.success;

    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          Icon(
            isWallet ? Icons.account_balance_wallet : Icons.payments,
            color: color,
          ),
          const SizedBox(width: GarajiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isWallet
                      ? 'محفظة — لا تستلم نقداً'
                      : 'نقدي — استلم من الراكب',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: color, fontWeight: FontWeight.w700),
                ),
                Text(
                  Money.iqd(ride.priceTotal),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
