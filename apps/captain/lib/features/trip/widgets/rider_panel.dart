import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../../shared/phone_actions.dart';
import '../trip_actions.dart';
import 'navigate_button.dart';
import 'chat_icon_button.dart';
import 'status_button_bar.dart';

class RiderPanel extends StatelessWidget {
  const RiderPanel({
    required this.entry,
    required this.bar,
    required this.busy,
    required this.onAction,
    this.order,
    this.tripId,
    super.key,
  });

  final TripRide entry;
  final TripActionBar bar;
  final bool busy;
  final Future<void> Function(TripAction action) onAction;

  final int? order;

  final int? tripId;

  bool get _seat => order != null;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final rider = entry.rider;
    final name = rider?.name ?? (_seat ? 'راكب' : 'الراكب');
    final phone = rider?.phone;
    final finished = entry.isFinished;
    final canReach = phone != null && phone.isNotEmpty && !finished;
    final canChat = tripId != null && !finished;
    final pickup = entry.pickup ?? entry.ride.pickup;
    final target = TripActions.navigationTarget(entry);
    final toDestination =
        entry.status == RideStatus.onboard ||
        entry.status == RideStatus.inProgress;
    final status = StatusLabels.rideForCaptain(entry.status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IconButtonTheme(
          data: const IconButtonThemeData(
            style: ButtonStyle(visualDensity: VisualDensity.compact),
          ),
          child: Row(
            children: [
              if (_seat)
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: finished ? context.palette.hint : colors.onSurface,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$order',
                    style: text.titleLarge?.copyWith(
                      color: colors.surface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                )
              else
                AvatarImage(name: name, size: 44),
              const SizedBox(width: GarajiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    if (_seat)
                      Text(
                        '${entry.ride.seats} مقاعد${entry.ride.frontSeat ? ' (منها الأمامي)' : ''} · $status',
                        style: text.bodySmall?.copyWith(
                          color: context.appMuted,
                        ),
                      )
                    else
                      Row(
                        children: [
                          if (rider != null) ...[
                            StarRating(value: rider.rating, size: 14),
                            const SizedBox(width: GarajiSpacing.xs),
                          ],
                          Flexible(
                            child: Text(
                              status,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.bodySmall?.copyWith(
                                color: context.appMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              if (canReach || canChat)
                Container(
                  width: 1,
                  height: 40,
                  margin: const EdgeInsets.symmetric(
                    horizontal: GarajiSpacing.sm,
                  ),
                  color: context.appBorder,
                ),
              if (canReach) ...[
                _Ring(
                  child: IconButton(
                    tooltip: 'اتصال',
                    icon: const Icon(Icons.call_outlined),
                    onPressed: () => PhoneActions.call(phone),
                  ),
                ),
                const SizedBox(width: GarajiSpacing.xs),
                _Ring(
                  child: IconButton(
                    tooltip: 'واتساب',
                    icon: const Icon(Icons.chat_outlined),
                    onPressed: () => PhoneActions.chat(phone),
                  ),
                ),
              ],
              if (canChat) ...[
                const SizedBox(width: GarajiSpacing.xs),
                _Ring(
                  child: ChatIconButton(
                    tripId: tripId!,
                    rideId: entry.rideId,
                    riderName: name,
                    rideStatus: entry.status,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (pickup.address != null) ...[
          const SizedBox(height: GarajiSpacing.md),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 20,
                color: colors.onSurface,
              ),
              const SizedBox(width: GarajiSpacing.sm),
              Expanded(
                child: Text(
                  pickup.address!,
                  style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ],
        if (target != null && !bar.isEmpty) ...[
          const SizedBox(height: GarajiSpacing.md),
          NavigateButton(
            target: target,
            roadPoint: TripActions.navigationRoadPoint(entry),
            filled: true,
            label: switch ((_seat, toDestination)) {
              (true, true) => 'الملاحة إلى وجهته',
              (true, false) => 'الملاحة إليه',
              (false, true) => 'الملاحة إلى الوجهة',
              (false, false) => 'الملاحة إلى الراكب',
            },
          ),
        ],
        OutlinedButtonTheme(
          data: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: colors.onSurface,
              side: BorderSide(
                color: colors.onSurface.withValues(alpha: 0.85),
                width: 1.4,
              ),
            ).merge(Theme.of(context).outlinedButtonTheme.style),
          ),
          child: StatusButtonBar(
            bar: bar,
            busy: busy,
            outlined: true,
            padding: const EdgeInsets.only(top: GarajiSpacing.sm),
            onAction: onAction,
          ),
        ),
      ],
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3),
        ),
      ),
      child: child,
    );
  }
}
