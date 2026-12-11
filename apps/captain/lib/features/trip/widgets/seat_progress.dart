import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import 'trip_layout.dart';

class SeatProgress extends StatelessWidget {
  const SeatProgress({required this.trip, super.key});

  final CaptainTrip trip;

  @override
  Widget build(BuildContext context) {
    final total = trip.seatsTotal ?? 0;
    final taken = trip.seatsTaken;
    final vehicle = trip.vehicle;
    final route = [trip.fromGovernorate?.nameAr, trip.toGovernorate?.nameAr]
        .whereType<String>()
        .join(' ← ');
    final vehicleLabel = vehicle == null
        ? null
        : [vehicle.brand, vehicle.model, vehicle.plate]
            .whereType<String>()
            .join(' · ');

    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FloatingCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'اكتمل $taken من $total',
                      style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  _StatusPill(
                    label: StatusLabels.trip(trip.status),
                    driving: trip.status.isDriving,
                  ),
                ],
              ),
              if (trip.tier != null) ...[
                const SizedBox(height: GarajiSpacing.xs),
                Row(
                  children: [
                    Icon(Icons.workspace_premium_outlined, size: 16, color: context.appMuted),
                    const SizedBox(width: GarajiSpacing.xs),
                    Text(
                      'فئة ${trip.tier!.nameAr}',
                      style: text.bodyMedium?.copyWith(color: context.appMuted, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: GarajiSpacing.lg),
              _SeatSegments(total: total, taken: taken),
            ],
          ),
        ),
        if (route.isNotEmpty || vehicleLabel != null) ...[
          const SizedBox(height: GarajiSpacing.sm),
          FloatingCard(
            padding: const EdgeInsets.symmetric(
              horizontal: GarajiSpacing.lg,
              vertical: GarajiSpacing.md,
            ),
            child: Row(
              children: [
                if (route.isNotEmpty) ...[
                  Icon(Icons.route_outlined, size: 22, color: colors.onSurface),
                  const SizedBox(width: GarajiSpacing.sm),
                  Text(
                    route,
                    maxLines: 1,
                    style: text.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ],
                if (route.isNotEmpty && vehicleLabel != null)
                  Container(
                    width: 1,
                    height: 32,
                    margin: const EdgeInsets.symmetric(horizontal: GarajiSpacing.md),
                    color: context.appBorder,
                  ),
                if (vehicleLabel != null)
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(Icons.directions_car_outlined, size: 22, color: colors.onSurface),
                        const SizedBox(width: GarajiSpacing.sm),
                        Flexible(
                          child: Text(
                            vehicleLabel,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: text.bodyMedium?.copyWith(color: colors.onSurface),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.driving});

  final String label;
  final bool driving;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            driving ? Icons.directions_car_rounded : Icons.event_available_outlined,
            size: 20,
            color: colors.onPrimary,
          ),
          const SizedBox(width: GarajiSpacing.xs),
          Text(
            label,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

class _SeatSegments extends StatelessWidget {
  const _SeatSegments({required this.total, required this.taken});

  final int total;
  final int taken;

  static const int _maxSegments = 12;

  @override
  Widget build(BuildContext context) {
    final filled = Theme.of(context).colorScheme.primary;
    final empty = context.palette.hint.withValues(alpha: 0.55);

    if (total <= 0 || total > _maxSegments) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
          value: total == 0 ? 0 : (taken / total).clamp(0.0, 1.0),
          minHeight: 10,
          color: filled,
          backgroundColor: empty,
        ),
      );
    }

    return Row(
      children: [
        for (var index = 0; index < total; index++) ...[
          if (index > 0) const SizedBox(width: GarajiSpacing.xs),
          Expanded(
            child: Container(
              height: 10,
              decoration: BoxDecoration(
                color: index < taken ? filled : empty,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
