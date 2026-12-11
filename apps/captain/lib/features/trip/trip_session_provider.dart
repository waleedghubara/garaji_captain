import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../shared/location_providers.dart';
import 'trip_actions.dart';
import 'trip_optimistic.dart';
import 'trip_polling_policy.dart';

final activeTripsProvider = FutureProvider<List<CaptainTrip>>((ref) async {
  final auth = ref.watch(authStateProvider);
  if (!auth.isAuthenticated) return const [];
  return ref.read(captainApiProvider).activeTrips();
});

class TripSession {
  const TripSession({
    required this.trip,
    this.offline = false,
    this.busy = false,
    this.gone = false,
  });

  final CaptainTrip trip;

  final bool offline;

  final bool busy;

  final bool gone;

  TripSession copyWith({
    CaptainTrip? trip,
    bool? offline,
    bool? busy,
    bool? gone,
  }) =>
      TripSession(
        trip: trip ?? this.trip,
        offline: offline ?? this.offline,
        busy: busy ?? this.busy,
        gone: gone ?? this.gone,
      );
}

class TripSessionNotifier extends AsyncNotifier<TripSession>
    with WidgetsBindingObserver {
  TripSessionNotifier(this.tripId);

  final int tripId;

  Poller? _poller;
  final List<StreamSubscription<PushEvent>> _pushes = [];

  bool _pausedByLifecycle = false;

  @override
  Future<TripSession> build() async {
    final api = ref.read(captainApiProvider);
    final bus = ref.read(pushBusProvider);

    _pushes.add(
      bus
          .of<RideUpdateEvent>()
          .where((event) => event.tripId == tripId)
          .listen((_) => _poller?.pokeNow()),
    );
    _pushes.add(
      bus
          .of<SeatTripEvent>()
          .where((event) => event.tripId == tripId)
          .listen((_) => _poller?.pokeNow()),
    );

    WidgetsBinding.instance.addObserver(this);

    ref.onDispose(() {
      WidgetsBinding.instance.removeObserver(this);
      for (final subscription in _pushes) {
        unawaited(subscription.cancel());
      }
      _poller?.dispose();
    });

    final trip = await api.tripById(tripId);
    _startPolling(trip.status);

    return TripSession(trip: trip);
  }

  void _startPolling(TripStatus status) {
    _poller?.dispose();
    if (TripPollingPolicy.intervalFor(status) == null) return;

    _poller = Poller(
      task: _fetch,
      interval: () =>
          TripPollingPolicy.intervalFor(state.value?.trip.status ?? status) ??
          TripPollingPolicy.maxBackoff,
      maxBackoff: TripPollingPolicy.maxBackoff,
      onError: _onFetchError,
    )..start(immediate: false);
  }

  Future<void> _fetch() async {
    final fresh = await ref.read(captainApiProvider).tripById(tripId);
    if (!ref.mounted) return;
    final current = state.value;

    state = AsyncValue.data(
      current == null
          ? TripSession(trip: fresh)
          : current.copyWith(trip: fresh, offline: false),
    );

    if (TripPollingPolicy.intervalFor(fresh.status) == null) {
      _poller?.stop();
    }
  }

  void _onFetchError(Object error, StackTrace stack) {
    if (!ref.mounted) return;
    final current = state.value;
    if (current == null) return;

    switch (TripPollingPolicy.classify(error)) {
      case TripFetchOutcome.retry:
        state = AsyncValue.data(current.copyWith(offline: true));
      case TripFetchOutcome.leave:
        _poller?.stop();
        state = AsyncValue.data(current.copyWith(gone: true));
        ref.invalidate(activeTripsProvider);
      case TripFetchOutcome.logout:
        _poller?.stop();
    }
  }

  @override
  // ignore: avoid_renaming_method_parameters
  void didChangeAppLifecycleState(AppLifecycleState lifecycle) {
    switch (lifecycle) {
      case AppLifecycleState.resumed:
        if (_pausedByLifecycle) {
          _pausedByLifecycle = false;
          _poller?.start();
        } else {
          _poller?.pokeNow();
        }
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        if (_poller?.isRunning ?? false) {
          _pausedByLifecycle = true;
          _poller?.stop();
        }
      case AppLifecycleState.inactive:
        break;
    }
  }

  Future<void> refresh() async {
    try {
      await _fetch();
    } catch (error, stack) {
      _onFetchError(error, stack);
    }
  }

  Future<String?> run(TripAction action, {required int? rideId}) async {
    final current = state.value;
    if (current == null || current.busy) return null;
    if (action.kind == TripActionKind.rideStatus && rideId == null) {
      return null;
    }
    if (action.kind == TripActionKind.finish) return null;

    final predicted = switch (action.kind) {
      TripActionKind.rideStatus => TripOptimistic.applyRideStatus(
          current.trip,
          rideId!,
          action.wireStatus ?? '',
        ),
      TripActionKind.tripDepart => TripOptimistic.applyDepart(current.trip),
      TripActionKind.tripStart => TripOptimistic.applyStart(current.trip),
      TripActionKind.tripComplete => TripOptimistic.applyComplete(current.trip),
      TripActionKind.finish => current.trip,
    };

    state = AsyncValue.data(
      current.copyWith(trip: predicted, busy: true),
    );

    try {
      final fresh = await _send(action, rideId);
      if (!ref.mounted) return null;
      state = AsyncValue.data(
        current.copyWith(trip: fresh, busy: false, offline: false),
      );
      if (TripPollingPolicy.intervalFor(fresh.status) == null) {
        _poller?.stop();
        ref.invalidate(activeTripsProvider);
      }
      return null;
    } on ApiException catch (error) {
      if (!ref.mounted) return null;
      state = AsyncValue.data(current.copyWith(busy: false));

      if (error.hasCode(ErrorCodes.invalidTransition)) {
        unawaited(refresh());
      }
      return ErrorView.messageFor(error);
    }
  }

  Future<CaptainTrip> _send(TripAction action, int? rideId) async {
    final api = ref.read(captainApiProvider);

    switch (action.kind) {
      case TripActionKind.tripDepart:
        return api.depart(tripId);
      case TripActionKind.tripStart:
        return api.start(tripId);
      case TripActionKind.tripComplete:
        return api.complete(tripId);
      case TripActionKind.finish:
        throw StateError('«انتهت الرحلة» محلّيّ — لا طلب له');
      case TripActionKind.rideStatus:
        final point = await ref.read(lastKnownPointProvider)();
        return api.updateRideStatus(
          tripId,
          rideId!,
          status: action.wireStatus ?? '',
          lat: point?.lat,
          lng: point?.lng,
        );
    }
  }

  Future<String?> cancel({required int reasonId, String? note}) async {
    final current = state.value;
    if (current == null || current.busy) return null;

    state = AsyncValue.data(current.copyWith(busy: true));

    try {
      final trip = await ref
          .read(captainApiProvider)
          .cancelTrip(tripId, reasonId: reasonId, note: note);
      if (!ref.mounted) return null;

      _poller?.stop();
      state = AsyncValue.data(
        current.copyWith(trip: trip, busy: false, offline: false),
      );
      ref.invalidate(activeTripsProvider);
      return null;
    } on ApiException catch (error) {
      if (!ref.mounted) return null;
      state = AsyncValue.data(current.copyWith(busy: false));

      if (error.hasCode(ErrorCodes.rideNotCancellable)) {
        unawaited(refresh());
      }
      return ErrorView.messageFor(error);
    }
  }

  Future<void> rateRider(int rideId, {required int stars, String? comment}) =>
      ref
          .read(captainApiProvider)
          .rateRider(tripId, rideId, stars: stars, comment: comment);
}

final tripSessionProvider =
    AsyncNotifierProvider.family<TripSessionNotifier, TripSession, int>(
  TripSessionNotifier.new,
);
