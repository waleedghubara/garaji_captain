import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../schedule_policy.dart';

class ScheduleCard extends StatelessWidget {
  const ScheduleCard({
    required this.ride,
    required this.now,
    required this.onOpen,
    super.key,
  });

  final Ride ride;
  final DateTime now;

  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final at = ride.scheduledAt!;
    final imminent = SchedulePolicy.isImminent(ride, now: now);
    final accent = imminent ? context.palette.warning : context.appMuted;

    return Card(
      margin: const EdgeInsets.only(bottom: GarajiSpacing.md),
      shape: RoundedRectangleBorder(
        borderRadius: GarajiRadii.cardRadius,
        side: BorderSide(
          color: imminent ? context.palette.warning : context.appBorder,
        ),
      ),
      child: InkWell(
        onTap: onOpen,
        borderRadius: GarajiRadii.cardRadius,
        child: Padding(
          padding: const EdgeInsets.all(GarajiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    GarajiDates.time(at),
                    style: GarajiText.number.copyWith(fontSize: 22),
                  ),
                  const Spacer(),
                  StatusChip(
                    label: SchedulePolicy.countdown(ride, now: now),
                    color: accent,
                    icon: Icons.schedule,
                  ),
                ],
              ),
              const SizedBox(height: GarajiSpacing.sm),
              Text(
                ride.routeLabel.isEmpty ? '—' : ride.routeLabel,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if ((ride.pickup.address ?? '').isNotEmpty)
                Text(
                  ride.pickup.address!,
                  style: GarajiText.caption.copyWith(color: context.appMuted),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              const SizedBox(height: GarajiSpacing.sm),
              Wrap(
                spacing: GarajiSpacing.sm,
                runSpacing: GarajiSpacing.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  StatusChip(
                    label: SchedulePolicy.modeLabel(ride),
                    color: context.palette.statusActive,
                    icon: ride.isSeatMode
                        ? Icons.event_seat_outlined
                        : Icons.directions_car_outlined,
                  ),
                  StatusChip(
                    label: StatusLabels.payment(ride.paymentMethod),
                    color: ride.paymentMethod.isWallet
                        ? context.palette.info
                        : context.palette.success,
                  ),
                ],
              ),
              const SizedBox(height: GarajiSpacing.sm),
              Row(
                children: [
                  Icon(Icons.person_outline, size: 18, color: context.appMuted),
                  const SizedBox(width: GarajiSpacing.xs),
                  Expanded(
                    child: Text(
                      ride.rider?.name ?? 'راكب',
                      style: GarajiText.body2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    'صافي ${Money.iqd(ride.captainEarnings)}',
                    textDirection: TextDirection.rtl,
                    style: GarajiText.body2.copyWith(
                      color: context.palette.success,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              if (imminent && onOpen != null) ...[
                const SizedBox(height: GarajiSpacing.md),
                PrimaryButton(
                  label: 'ابدأ التوجه',
                  icon: Icons.navigation_outlined,
                  onPressed: () async => onOpen!(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
