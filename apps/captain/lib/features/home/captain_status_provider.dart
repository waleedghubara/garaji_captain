import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'go_online_policy.dart';

enum ModePhase {
  idle,

  switching,

  locked,
}

sealed class ModeChangeResult {
  const ModeChangeResult();
}

class ModeChanged extends ModeChangeResult {
  const ModeChanged();
}

class ModeRejected extends ModeChangeResult {
  const ModeRejected(this.kind, this.messageAr);

  final ModeRejection kind;
  final String messageAr;
}

class ModeSwitchingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void begin() => state = true;
  void end() => state = false;
}

final modeSwitchingProvider =
    NotifierProvider<ModeSwitchingNotifier, bool>(ModeSwitchingNotifier.new);

final modePhaseProvider = Provider<ModePhase>((ref) {
  if (ref.watch(modeSwitchingProvider)) return ModePhase.switching;
  final status = ref.watch(captainStatusProvider).value;
  return (status?.isModeLocked ?? false) ? ModePhase.locked : ModePhase.idle;
});

final captainVehiclesProvider = FutureProvider<List<Vehicle>>((ref) async {
  final auth = ref.watch(authStateProvider);
  if (!auth.isAuthenticated) return const [];
  return ref.read(captainApiProvider).vehicles();
});

class CaptainStatusNotifier extends AsyncNotifier<CaptainStatus> {
  final List<StreamSubscription<PushEvent>> _pushes = [];

  @override
  Future<CaptainStatus> build() {
    final bus = ref.read(pushBusProvider);

    _pushes.add(
      bus.of<WalletUpdateEvent>().listen((_) => unawaited(refresh())),
    );

    _pushes
      ..add(bus.of<RideUpdateEvent>().listen((_) => unawaited(refresh())))
      ..add(bus.of<SeatTripEvent>().listen((_) => unawaited(refresh())));

    ref.onDispose(() {
      for (final subscription in _pushes) {
        unawaited(subscription.cancel());
      }
    });

    return ref.read(captainApiProvider).status();
  }

  Future<void> refresh() async {
    final previous = state.value;
    final next = await AsyncValue.guard(
      () => ref.read(captainApiProvider).status(),
    );
    if (!ref.mounted) return;

    state = next.hasError && previous != null
        ? AsyncValue.data(previous)
        : next;
  }

  Future<ModeChangeResult> setMode(
    CaptainMode mode, {
    int? vehicleId,
    int? seatsFromGovernorateId,
    int? seatsToGovernorateId,
    int? seatsOffered,
    bool? frontSeatOffered,
  }) async {
    final previous = state.value;
    if (previous == null) {
      return const ModeRejected(ModeRejection.other, 'أعد المحاولة');
    }

    final missing = GoOnlinePolicy.validate(
      mode: mode,
      vehicleId: vehicleId,
      fromGovernorateId: seatsFromGovernorateId,
      toGovernorateId: seatsToGovernorateId,
    );
    if (missing != null) {
      return ModeRejected(ModeRejection.validation, missing);
    }

    ref.read(modeSwitchingProvider.notifier).begin();

    try {
      final presence = await ref.read(captainApiProvider).setStatus(
            mode: mode.value,
            vehicleId: vehicleId,
            seatsFromGovernorateId: seatsFromGovernorateId,
            seatsToGovernorateId: seatsToGovernorateId,
            seatsOffered: mode == CaptainMode.seats ? seatsOffered : null,
            frontSeatOffered: mode == CaptainMode.seats ? frontSeatOffered : null,
          );
      if (!ref.mounted) return const ModeChanged();

      state = AsyncValue.data(
        previous.copyWith(
          mode: presence.mode,
          vehicleId: presence.vehicleId,
          seatsFromGovernorateId: presence.seatsFromGovernorateId,
          seatsToGovernorateId: presence.seatsToGovernorateId,
          seatsOffered: presence.seatsOffered,
          frontSeatOffered: presence.frontSeatOffered,
          modeChangedAt: presence.modeChangedAt,
          currentTripId: presence.currentTripId,
        ),
      );
      return const ModeChanged();
    } on ApiException catch (error) {
      final kind = GoOnlinePolicy.classify(error);

      if (kind == ModeRejection.locked || kind == ModeRejection.account) {
        unawaited(refresh());
      }
      return ModeRejected(kind, ErrorView.messageFor(error));
    } finally {
      if (ref.mounted) ref.read(modeSwitchingProvider.notifier).end();
    }
  }
}

final captainStatusProvider =
    AsyncNotifierProvider<CaptainStatusNotifier, CaptainStatus>(
  CaptainStatusNotifier.new,
);
