import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../app/router.dart';
import '../home/captain_status_provider.dart';
import 'rate_rider_dialog.dart';
import 'seat_roster.dart';
import 'trip_actions.dart';
import 'trip_cancel_policy.dart';
import 'trip_session_provider.dart';
import 'views/full_car_trip_view.dart';
import 'views/seat_trip_view.dart';
import 'widgets/cancel_trip_sheet.dart';

class TripScreen extends ConsumerStatefulWidget {
  const TripScreen({required this.tripId, super.key});

  final int tripId;

  @override
  ConsumerState<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends ConsumerState<TripScreen> {
  bool _left = false;

  @override
  void initState() {
    super.initState();
    _wakelock(true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final value = ref.read(tripSessionProvider(widget.tripId)).value;
      if (value != null) _reactTo(null, value);
    });
  }

  void _reactTo(TripSession? previous, TripSession value) {
    if (value.gone) {
      _leave('انتهت هذه الرحلة');
      return;
    }

    final external = TripCancelPolicy.externalExitMessage(value.trip);
    if (external != null) {
      _leave(external);
      return;
    }

    final roster = SeatRoster.describeChange(previous?.trip, value.trip);
    if (roster != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(roster)));
    }
  }

  @override
  void dispose() {
    _wakelock(false);
    super.dispose();
  }

  void _wakelock(bool enable) {
    try {
      enable ? WakelockPlus.enable() : WakelockPlus.disable();
    } catch (_) {
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = tripSessionProvider(widget.tripId);
    final session = ref.watch(provider);

    ref.listen(provider, (previous, next) {
      final value = next.value;
      if (value != null) _reactTo(previous?.value, value);
    });

    final theme = Theme.of(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(Routes.home);
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          systemOverlayStyle:
              context.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
          title: const Text('الرحلة'),
          titleTextStyle: theme.appBarTheme.titleTextStyle?.copyWith(fontWeight: FontWeight.w800),
          leading: IconButton(
            icon: const Icon(Icons.home_outlined),
            tooltip: 'الرئيسية',
            onPressed: () => context.go(Routes.home),
          ),
          actions: [
            if (session.value != null) _CancelAction(trip: session.value!.trip,
                onCancel: _cancel,),
          ],
          bottom: (session.value?.offline ?? false)
              ? const PreferredSize(
                  preferredSize: Size.fromHeight(28),
                  child: OfflineBanner(),
                )
              : null,
        ),
        body: session.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => SafeArea(
            child: ErrorView(
              error: error,
              onRetry: () async => ref.invalidate(provider),
            ),
          ),
          data: (value) => value.trip.isSeatTrip
              ? SeatTripView(session: value, onAction: _onAction)
              : FullCarTripView(session: value, onAction: _onAction),
        ),
      ),
    );
  }

  Future<void> _onAction(TripAction action, int? rideId) async {
    if (action.kind == TripActionKind.finish) {
      _finish();
      return;
    }

    final notifier = ref.read(tripSessionProvider(widget.tripId).notifier);
    final error = await notifier.run(action, rideId: rideId);
    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    final trip = ref.read(tripSessionProvider(widget.tripId)).value?.trip;

    switch (action.kind) {
      case TripActionKind.tripComplete:
        await _afterComplete();
      case TripActionKind.rideStatus when action.wireStatus == 'no_show':
        if (trip != null && !trip.isSeatTrip) {
          _leave('سُجّل عدم حضور الراكب');
        }
      case TripActionKind.rideStatus:
      case TripActionKind.tripDepart:
      case TripActionKind.tripStart:
      case TripActionKind.finish:
        break;
    }
  }

  Future<void> _afterComplete() async {
    final trip = ref.read(tripSessionProvider(widget.tripId)).value?.trip;
    if (trip == null) {
      _finish();
      return;
    }

    final single = trip.isSeatTrip ? null : trip.rides.firstOrNull;
    if (single != null && !single.ride.paymentMethod.isWallet) {
      await showCashReminder(context, amount: single.ride.priceTotal);
      if (!mounted) return;
    }

    for (final entry
        in trip.rides.where((e) => e.status == RideStatus.completed)) {
      final rating = await showRateRiderDialog(
        context,
        riderName: entry.rider?.name ?? 'الراكب',
      );
      if (!mounted) return;
      if (rating == null) continue;

      try {
        await ref.read(tripSessionProvider(widget.tripId).notifier).rateRider(
              entry.rideId,
              stars: rating.stars,
              comment: rating.comment,
            );
      } catch (_) {
      }
      if (!mounted) return;
    }

    _finish();
  }

  void _finish() {
    if (!mounted || _left) return;
    _left = true;
    unawaited(ref.read(captainStatusProvider.notifier).refresh());
    context.go(Routes.tripDone);
  }

  Future<void> _cancel() async {
    final choice = await showCancelTripSheet(context);
    if (choice == null || !mounted) return;

    final message = await ref
        .read(tripSessionProvider(widget.tripId).notifier)
        .cancel(reasonId: choice.reasonId, note: choice.note);
    if (!mounted) return;

    if (message != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
      return;
    }

    _leave('أُلغيت الرحلة');
  }

  void _leave(String message) {
    if (!mounted || _left) return;
    _left = true;
    unawaited(ref.read(captainStatusProvider.notifier).refresh());
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    context.go(Routes.home);
  }
}

class _CancelAction extends ConsumerWidget {
  const _CancelAction({required this.trip, required this.onCancel});

  final CaptainTrip trip;
  final Future<void> Function() onCancel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!trip.status.isActive) return const SizedBox.shrink();

    final blocked = TripCancelPolicy.blockedReason(trip, ref.watch(appConfigProvider).cancelRules);

    return IconButton(
      tooltip: blocked ?? 'إلغاء الرحلة',
      icon: const Icon(Icons.cancel_outlined),
      onPressed: blocked == null
          ? onCancel
          : () => ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(blocked))),
    );
  }
}
