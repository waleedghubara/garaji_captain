import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'offer_inbox.dart';

sealed class AcceptOutcome {
  const AcceptOutcome();
}

class OfferAccepted extends AcceptOutcome {
  const OfferAccepted(this.tripId);
  final int tripId;
}

class OfferGone extends AcceptOutcome {
  const OfferGone(this.reason);
  final OfferCloseReason reason;
}

class AcceptRejected extends AcceptOutcome {
  const AcceptRejected(this.messageAr);
  final String messageAr;
}

class OfferInboxNotifier extends Notifier<OfferInboxState> {
  Timer? _poller;
  StreamSubscription<PushEvent>? _offers;
  StreamSubscription<PushEvent>? _closed;

  @override
  OfferInboxState build() {
    final bus = ref.read(pushBusProvider);

    _offers = bus.of<RideOfferEvent>().listen((_) => unawaited(refresh()));
    _closed = bus.of<OfferClosedEvent>().listen((event) {
      final id = event.offerId;
      if (id == null) return;
      state = state.close(id, _reasonFrom(event.reason));
    });

    ref.onDispose(() {
      _poller?.cancel();
      _offers?.cancel();
      _closed?.cancel();
    });

    unawaited(refresh());
    return const OfferInboxState();
  }

  void startPolling() {
    _poller?.cancel();
    _poller = Timer.periodic(
      const Duration(seconds: 5),
      (_) => unawaited(refresh()),
    );
  }

  void stopPolling() {
    _poller?.cancel();
    _poller = null;
  }

  Future<void> refresh() async {
    try {
      final offers = await ref.read(captainApiProvider).offers();
      final now = ref.read(serverClockProvider).now();
      state = state.hydrate(offers, now: now).expireStale(now: now);
    } catch (_) {
    }
  }

  void timeout(int offerId) =>
      state = state.close(offerId, OfferCloseReason.timeout);

  Future<void> reject(int offerId) async {
    state = state.close(offerId, OfferCloseReason.cancelled);
    try {
      await ref.read(captainApiProvider).rejectOffer(offerId);
    } catch (_) {
    }
  }

  Future<AcceptOutcome> accept(int offerId) async {
    try {
      final result = await ref.read(captainApiProvider).acceptOffer(offerId);
      state = state.close(offerId, OfferCloseReason.accepted);
      return OfferAccepted(result.trip.id);
    } on ApiException catch (error) {
      final reason = switch (error.errorCode) {
        ErrorCodes.alreadyTaken => OfferCloseReason.takenByOther,
        ErrorCodes.offerExpired => OfferCloseReason.timeout,
        _ => null,
      };

      if (reason != null) {
        state = state.close(offerId, reason);
        return OfferGone(reason);
      }

      return AcceptRejected(ErrorView.messageFor(error));
    }
  }

  OfferCloseReason _reasonFrom(String? raw) => switch (raw) {
        'taken_by_other' => OfferCloseReason.takenByOther,
        'cancelled' => OfferCloseReason.cancelled,
        'timeout' => OfferCloseReason.timeout,
        _ => OfferCloseReason.takenByOther,
      };
}

final offerInboxProvider =
    NotifierProvider<OfferInboxNotifier, OfferInboxState>(
  OfferInboxNotifier.new,
);
