import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../trip/cancellation_reasons_provider.dart';
import '../trip/rate_rider_dialog.dart';
import 'trip_history_policy.dart';
import 'trips_history_provider.dart';

class TripDetailsScreen extends ConsumerWidget {
  const TripDetailsScreen({required this.tripId, super.key});

  final int tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = tripDetailsProvider(tripId);
    final details = ref.watch(provider);

    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل الرحلة')),
      body: details.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(provider),
        ),
        data: (trip) => RefreshIndicator(
          onRefresh: () => ref.refresh(provider.future),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(GarajiSpacing.lg),
            children: [
              if (trip.status.isActive) _ActiveBanner(tripId: trip.id),
              _Header(trip: trip),
              const SizedBox(height: GarajiSpacing.lg),
              _MoneyCard(trip: trip),
              const SizedBox(height: GarajiSpacing.lg),
              Text(
                trip.isSeatTrip ? 'الركّاب' : 'الراكب',
                style: GarajiText.headline3.copyWith(color: context.appText),
              ),
              const SizedBox(height: GarajiSpacing.sm),
              for (final entry in trip.rides)
                _RiderSection(
                  trip: trip,
                  entry: entry,
                  onRate: () => _rate(context, ref, trip, entry),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _rate(
    BuildContext context,
    WidgetRef ref,
    CaptainTrip trip,
    TripRide entry,
  ) async {
    final rating = await showRateRiderDialog(
      context,
      riderName: entry.rider?.name ?? 'الراكب',
    );
    if (rating == null || !context.mounted) return;

    try {
      await ref.read(captainApiProvider).rateRider(
            trip.id,
            entry.rideId,
            stars: rating.stars,
            comment: rating.comment,
          );
      ref.invalidate(tripDetailsProvider(trip.id));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('شكراً على تقييمك')));
    } on ApiException catch (error) {
      if (!context.mounted) return;
      ref.invalidate(tripDetailsProvider(trip.id));
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(ErrorView.messageFor(error))));
    }
  }
}

class _ActiveBanner extends StatelessWidget {
  const _ActiveBanner({required this.tripId});

  final int tripId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: GarajiSpacing.lg),
      child: Material(
        color: context.palette.statusActive,
        borderRadius: GarajiRadii.cardRadius,
        child: InkWell(
          borderRadius: GarajiRadii.cardRadius,
          onTap: () => context.go(Routes.trip(tripId)),
          child: Padding(
            padding: EdgeInsets.all(GarajiSpacing.md),
            child: Row(
              children: [
                Icon(Icons.navigation, color: context.palette.onStatus),
                SizedBox(width: GarajiSpacing.sm),
                Expanded(
                  child: Text(
                    'هذه الرحلة نشطة — افتحها لمتابعتها',
                    style: TextStyle(
                      color: context.palette.onStatus,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Icon(Icons.chevron_right, color: context.palette.onStatus),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.trip});

  final CaptainTrip trip;

  @override
  Widget build(BuildContext context) {
    final vehicle = TripHistoryPolicy.vehicleLabel(trip.vehicle);
    final moments = <(String, DateTime?)>[
      ('مجدولة', trip.scheduledAt),
      ('انطلقت', trip.departedAt),
      ('بدأت', trip.startedAt),
      ('اكتملت', trip.completedAt),
    ];

    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      decoration: BoxDecoration(
        color: context.appSurface,
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.appBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  TripHistoryPolicy.routeLabel(trip),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              StatusChip(
                label: StatusLabels.trip(trip.status),
                color: TripHistoryPolicy.statusColor(trip.status, context.palette),
              ),
            ],
          ),
          const SizedBox(height: GarajiSpacing.sm),
          Text(
            TripHistoryPolicy.modeLabel(trip),
            style: GarajiText.body2.copyWith(color: context.appMuted),
          ),
          if (vehicle != null)
            Text(
              vehicle,
              style: GarajiText.body2.copyWith(color: context.appMuted),
            ),
          const SizedBox(height: GarajiSpacing.md),
          for (final (label, at) in moments)
            if (at != null) _Moment(label: label, at: at),
        ],
      ),
    );
  }
}

class _Moment extends StatelessWidget {
  const _Moment({required this.label, required this.at});

  final String label;
  final DateTime at;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: GarajiSpacing.xs),
      child: Row(
        children: [
          Text(label, style: GarajiText.caption.copyWith(color: context.appMuted)),
          const SizedBox(width: GarajiSpacing.sm),
          Text(GarajiDates.full(at), style: GarajiText.caption),
        ],
      ),
    );
  }
}

class _MoneyCard extends StatelessWidget {
  const _MoneyCard({required this.trip});

  final CaptainTrip trip;

  @override
  Widget build(BuildContext context) {
    final money = TripHistoryPolicy.money(trip);

    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      decoration: BoxDecoration(
        color: context.palette.success.withValues(alpha: 0.08),
        borderRadius: GarajiRadii.cardRadius,
      ),
      child: Column(
        children: [
          _MoneyRow(label: 'السعر', value: Money.iqd(money.gross)),
          _MoneyRow(label: 'العمولة', value: Money.iqd(-money.commission)),
          const Divider(),
          _MoneyRow(
            label: 'صافي أرباحك',
            value: Money.iqd(money.net),
            bold: true,
            color: context.palette.success,
          ),
          if (trip.status.isActive && trip.cashTotal > 0)
            _MoneyRow(
              label: 'نقد تستلمه من الركّاب',
              value: Money.iqd(trip.cashTotal),
            ),
        ],
      ),
    );
  }
}

class _MoneyRow extends StatelessWidget {
  const _MoneyRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.color,
  });

  final String label;
  final String value;
  final bool bold;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final style = (bold ? GarajiText.number : GarajiText.body1)
        .copyWith(color: color ?? context.appText);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: GarajiSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, textDirection: TextDirection.rtl, style: style),
        ],
      ),
    );
  }
}

class _RiderSection extends ConsumerWidget {
  const _RiderSection({
    required this.trip,
    required this.entry,
    required this.onRate,
  });

  final CaptainTrip trip;
  final TripRide entry;
  final Future<void> Function() onRate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ride = entry.ride;
    final rider = entry.rider;
    final timeline = TripHistoryPolicy.timeline(ride);

    return Card(
      margin: const EdgeInsets.only(bottom: GarajiSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(GarajiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                AvatarImage(name: rider?.name, size: 40),
                const SizedBox(width: GarajiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rider?.name ?? 'راكب',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (trip.isSeatTrip)
                        Text('${ride.seats} مقاعد', style: GarajiText.caption),
                    ],
                  ),
                ),
                StatusChip.ride(entry.status, forCaptain: true),
              ],
            ),
            const SizedBox(height: GarajiSpacing.md),
            _Detail(label: 'السعر', value: Money.iqd(ride.priceTotal)),
            _Detail(label: 'العمولة', value: Money.iqd(-ride.commissionAmount)),
            _Detail(label: 'الدفع', value: StatusLabels.payment(ride.paymentMethod)),
            if (ride.status.isCancelled || ride.status == RideStatus.noShow)
              _CancelInfo(ride: ride),
            const SizedBox(height: GarajiSpacing.sm),
            _Ratings(entry: entry, onRate: onRate),
            if (timeline.isNotEmpty)
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: const Text('الخط الزمني'),
                children: [
                  for (final event in timeline)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.circle, size: 10),
                      title: Text(StatusLabels.rideForCaptain(event.status)),
                      subtitle: Text(
                        '${GarajiDates.full(event.at)} · '
                        '${TripHistoryPolicy.actorLabel(event.actorType)}',
                        style: GarajiText.caption,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: GarajiText.body2.copyWith(color: context.appMuted),
            ),
          ),
          Text(value, textDirection: TextDirection.rtl, style: GarajiText.body2),
        ],
      ),
    );
  }
}

class _CancelInfo extends ConsumerWidget {
  const _CancelInfo({required this.ride});

  final Ride ride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audience = TripHistoryPolicy.reasonsAudience(ride);
    final reasons = audience == null
        ? const <CancellationReason>[]
        : ref.watch(cancellationReasonsForProvider(audience)).value ??
            const <CancellationReason>[];
    final reason = TripHistoryPolicy.reasonText(reasons, ride.cancelReasonId);
    final note = ride.cancelNote?.trim();

    return Container(
      margin: const EdgeInsets.only(top: GarajiSpacing.sm),
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.palette.error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(GarajiRadii.sm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            reason == null ? 'السبب: غير مذكور' : 'السبب: $reason',
            style: GarajiText.body2.copyWith(
              color: context.palette.error,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (note != null && note.isNotEmpty)
            Text('ملاحظة: $note', style: GarajiText.caption),
          if (ride.cancelledAt != null)
            Text(
              GarajiDates.full(ride.cancelledAt!),
              style: GarajiText.caption.copyWith(color: context.appMuted),
            ),
        ],
      ),
    );
  }
}

class _Ratings extends StatelessWidget {
  const _Ratings({required this.entry, required this.onRate});

  final TripRide entry;
  final Future<void> Function() onRate;

  @override
  Widget build(BuildContext context) {
    final ride = entry.ride;
    final mine = ride.captainRating;
    final theirs = ride.riderRating;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (mine != null)
          _RatingRow(label: 'تقييمك للراكب', stars: mine)
        else if (TripHistoryPolicy.canRate(entry))
          SecondaryButton(
            label: 'قيّم الراكب',
            icon: Icons.star_outline,
            onPressed: onRate,
          ),
        if (theirs != null) _RatingRow(label: 'تقييم الراكب لك', stars: theirs),
      ],
    );
  }
}

class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.label, required this.stars});

  final String label;
  final int stars;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: GarajiText.body2.copyWith(color: context.appMuted),
            ),
          ),
          StarRating(value: stars.toDouble(), size: 16),
        ],
      ),
    );
  }
}
