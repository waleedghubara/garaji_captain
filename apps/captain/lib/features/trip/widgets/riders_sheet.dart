import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../seat_roster.dart';
import '../trip_actions.dart';
import '../trip_session_provider.dart';
import 'rider_panel.dart';

Future<void> showRidersSheet(
  BuildContext context, {
  required ValueListenable<TripSession> session,
  required Future<void> Function(TripAction action, int? rideId) onAction,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, controller) => ValueListenableBuilder<TripSession>(
        valueListenable: session,
        builder: (context, value, _) {
          final trip = value.trip;
          final rides = SeatRoster.inPickupOrder(trip);
          return ListView(
            controller: controller,
            padding: const EdgeInsets.fromLTRB(
              GarajiSpacing.lg,
              0,
              GarajiSpacing.lg,
              GarajiSpacing.xl,
            ),
            children: [
              Text(
                '${RidersSheetCopy.title} (${rides.length})',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: GarajiSpacing.md),
              if (trip.cashTotal > 0) ...[
                CashExpectedCard(amount: trip.cashTotal),
                const SizedBox(height: GarajiSpacing.md),
              ],
              for (var index = 0; index < rides.length; index++)
                Padding(
                  padding: const EdgeInsets.only(bottom: GarajiSpacing.md),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: GarajiRadii.cardRadius,
                      border: Border.all(color: context.appBorder),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(GarajiSpacing.lg),
                      child: RiderPanel(
                        order: index + 1,
                        tripId: trip.id,
                        entry: rides[index],
                        bar: TripActions.forSeatRide(trip, rides[index]),
                        busy: value.busy,
                        onAction: (action) => onAction(action, rides[index].rideId),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    ),
  );
}

class RidersSheetCopy {
  const RidersSheetCopy._();

  static const String title = 'الركاب';
}

class CashExpectedCard extends StatelessWidget {
  const CashExpectedCard({required this.amount, super.key});

  final int amount;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.md,
      ),
      decoration: BoxDecoration(
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.appBorder),
      ),
      child: Row(
        children: [
          Icon(Icons.payments_outlined, color: colors.onSurface),
          const SizedBox(width: GarajiSpacing.md),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                SeatCashCopy.expected,
                maxLines: 1,
                style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ),
          Text(
            Money.iqd(amount),
            style: text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class SeatCashCopy {
  const SeatCashCopy._();

  static const String expected = 'المبلغ النقدي المتوقع';
}
