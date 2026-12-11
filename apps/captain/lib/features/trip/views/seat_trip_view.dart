import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../home/captain_status_provider.dart';
import '../seat_roster.dart';
import '../trip_actions.dart';
import '../trip_session_provider.dart';
import '../widgets/rider_panel.dart';
import '../widgets/riders_sheet.dart';
import '../widgets/seat_progress.dart';
import '../widgets/status_button_bar.dart';
import '../widgets/trip_layout.dart';
import '../widgets/trip_map.dart';

class SeatTripView extends ConsumerStatefulWidget {
  const SeatTripView({
    required this.session,
    required this.onAction,
    this.tileProvider,
    super.key,
  });

  final TripSession session;

  final Future<void> Function(TripAction action, int? rideId) onAction;

  final TileProvider? tileProvider;

  @override
  ConsumerState<SeatTripView> createState() => _SeatTripViewState();
}

class _SeatTripViewState extends ConsumerState<SeatTripView> {
  late final ValueNotifier<TripSession> _live = ValueNotifier(widget.session);

  @override
  void didUpdateWidget(covariant SeatTripView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _live.value = widget.session;
  }

  @override
  void dispose() {
    _live.dispose();
    super.dispose();
  }

  void _openRiders() => unawaited(
        showRidersSheet(context, session: _live, onAction: widget.onAction),
      );

  @override
  Widget build(BuildContext context) {
    final session = widget.session;
    final trip = session.trip;
    final rides = SeatRoster.inPickupOrder(trip);
    final open = trip.status == TripStatus.open;
    final focus = SeatRoster.focus(trip);
    final tripBar = TripActions.forSeatTrip(trip);
    final note = tripBar.note;

    final status = ref.watch(captainStatusProvider).value;
    final here = (status?.lat != null && status?.lng != null)
        ? GeoPoint(lat: status!.lat!, lng: status.lng!)
        : null;

    return TripLayout(
      map: TripMap(
        pickups: [
          for (final entry in rides) entry.pickup ?? entry.ride.pickup,
        ],
        numbered: true,
        dropoff: rides.isEmpty ? null : rides.first.ride.dropoff,
        captain: here,
        tileProvider: widget.tileProvider,
      ),
      top: [SeatProgress(trip: trip)],
      bottom: [
        if (open) const _WaitingPulse(),
        if (focus != null)
          FloatingCard(
            padding: const EdgeInsets.fromLTRB(
              GarajiSpacing.lg,
              0,
              GarajiSpacing.lg,
              GarajiSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Handle(onOpen: _openRiders),
                RiderPanel(
                  order: rides.indexOf(focus) + 1,
                  tripId: trip.id,
                  entry: focus,
                  bar: TripActions.forSeatRide(trip, focus),
                  busy: session.busy,
                  onAction: (action) => widget.onAction(action, focus.rideId),
                ),
              ],
            ),
          ),
        if (rides.isEmpty && !open)
          const FloatingCard(
            child: Row(
              children: [
                Icon(Icons.airline_seat_recline_normal_outlined),
                SizedBox(width: GarajiSpacing.md),
                Expanded(child: Text('لا ركّاب في هذه الرحلة')),
              ],
            ),
          ),
        if (rides.isNotEmpty)
          _RidersCard(
            label: SeatRoster.ridersLabel(trip),
            cashTotal: trip.cashTotal,
            onTap: _openRiders,
          ),
        if (!tripBar.isEmpty)
          StatusButtonBar(
            bar: tripBar,
            busy: session.busy,
            padding: EdgeInsets.zero,
            onAction: (action) => widget.onAction(action, null),
          )
        else if (note != null && !open)
          FloatingCard(
            child: Text(
              note,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
      ],
    );
  }
}

class _Handle extends StatelessWidget {
  const _Handle({required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      button: true,
      label: RidersSheetCopy.title,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onOpen,
        onVerticalDragEnd: (details) {
          if ((details.primaryVelocity ?? 0) < 0) onOpen();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: GarajiSpacing.md),
          child: Center(
            child: Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: context.palette.hint,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RidersCard extends StatelessWidget {
  const _RidersCard({
    required this.label,
    required this.cashTotal,
    required this.onTap,
  });

  final String label;
  final int cashTotal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return FloatingCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.md,
      ),
      child: Row(
        children: [
          const Icon(Icons.groups_outlined, size: 28),
          const SizedBox(width: GarajiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                if (cashTotal > 0)
                  Wrap(
                    spacing: GarajiSpacing.xs,
                    children: [
                      Text(SeatCashCopy.expected, style: text.bodySmall?.copyWith(color: context.appMuted)),
                      Text(Money.iqd(cashTotal), style: text.bodySmall?.copyWith(fontWeight: FontWeight.w800)),
                    ],
                  ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class _WaitingPulse extends StatefulWidget {
  const _WaitingPulse();

  @override
  State<_WaitingPulse> createState() => _WaitingPulseState();
}

class _WaitingPulseState extends State<_WaitingPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return FloatingCard(
      padding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FadeTransition(
            opacity: Tween<double>(begin: 0.3, end: 1).animate(_pulse),
            child: Icon(Icons.schedule_rounded, size: 20, color: colors.onSurface),
          ),
          const SizedBox(width: GarajiSpacing.sm),
          Text(
            'بانتظار ركاب…',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: colors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
