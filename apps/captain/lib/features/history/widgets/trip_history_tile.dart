import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../trip_history_policy.dart';

class TripHistoryTile extends StatelessWidget {
  const TripHistoryTile({required this.trip, required this.onTap, super.key});

  final CaptainTrip trip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final money = TripHistoryPolicy.money(trip);
    final when = TripHistoryPolicy.when(trip);
    final color = TripHistoryPolicy.statusColor(trip.status, context.palette);
    final riderName =
        trip.rides.isNotEmpty ? trip.rides.first.rider?.name : null;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.xs,
      ),
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.12),
        foregroundColor: color,
        child: Icon(
          trip.isSeatTrip
              ? Icons.event_seat_outlined
              : Icons.directions_car_outlined,
          size: 20,
        ),
      ),
      title: Text(
        TripHistoryPolicy.routeLabel(trip),
        style: GarajiText.body1.copyWith(fontWeight: FontWeight.w700),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            trip.isSeatTrip
                ? TripHistoryPolicy.modeLabel(trip)
                : (riderName ?? TripHistoryPolicy.modeLabel(trip)),
            style: GarajiText.caption,
          ),
          if (when != null)
            Text(
              GarajiDates.full(when),
              style: GarajiText.caption.copyWith(color: context.appMuted),
            ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          StatusChip(label: StatusLabels.trip(trip.status), color: color),
          const SizedBox(height: GarajiSpacing.xs),
          if (money.riders > 0)
            Text(
              Money.iqd(money.net),
              textDirection: TextDirection.rtl,
              style: GarajiText.caption.copyWith(
                color: context.palette.success,
                fontWeight: FontWeight.w700,
              ),
            ),
        ],
      ),
    );
  }
}
