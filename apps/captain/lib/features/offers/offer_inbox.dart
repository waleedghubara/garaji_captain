import 'package:garaji_core/garaji_core.dart';

enum OfferCloseReason {
  takenByOther('تم قبول الطلب من كابتن آخر'),
  cancelled('ألغى الراكب الطلب'),
  timeout('انتهى الوقت'),
  accepted('');

  const OfferCloseReason(this.messageAr);
  final String messageAr;
}

class OfferInboxState {
  const OfferInboxState({
    this.current,
    this.queue = const [],
    this.seen = const [],
    this.closed = const {},
  });

  final Offer? current;

  final List<Offer> queue;

  final List<int> seen;

  final Map<int, OfferCloseReason> closed;

  static const int _seenLimit = 100;

  bool get isEmpty => current == null && queue.isEmpty;

  OfferInboxState push(Offer offer, {required DateTime now}) {
    if (seen.contains(offer.offerId) || closed.containsKey(offer.offerId)) {
      return this;
    }
    if (!offer.expiresAt.isAfter(now)) return this;

    final nextSeen = [
      ...seen.where((id) => id != offer.offerId),
      offer.offerId,
    ];
    final trimmed = nextSeen.length > _seenLimit
        ? nextSeen.sublist(nextSeen.length - _seenLimit)
        : nextSeen;

    if (current == null) {
      return OfferInboxState(
        current: offer,
        queue: queue,
        seen: trimmed,
        closed: closed,
      );
    }

    final nextQueue = [...queue, offer]
      ..sort((a, b) => a.expiresAt.compareTo(b.expiresAt));

    return OfferInboxState(
      current: current,
      queue: nextQueue,
      seen: trimmed,
      closed: closed,
    );
  }

  OfferInboxState close(int offerId, OfferCloseReason reason) {
    final nextQueue = queue.where((o) => o.offerId != offerId).toList();
    final closingCurrent = current?.offerId == offerId;

    return OfferInboxState(
      current: closingCurrent
          ? (nextQueue.isEmpty ? null : nextQueue.first)
          : current,
      queue: closingCurrent
          ? (nextQueue.isEmpty ? const [] : nextQueue.sublist(1))
          : nextQueue,
      seen: seen,
      closed: {...closed, offerId: reason},
    );
  }

  OfferInboxState hydrate(List<Offer> offers, {required DateTime now}) {
    final live = offers
        .where((o) => !closed.containsKey(o.offerId) && o.expiresAt.isAfter(now))
        .toList()
      ..sort((a, b) => a.expiresAt.compareTo(b.expiresAt));

    final keepCurrent =
        current != null && live.any((o) => o.offerId == current!.offerId)
            ? current
            : null;

    final rest = live.where((o) => o.offerId != keepCurrent?.offerId).toList();
    final nextSeen = [...seen];
    for (final offer in live) {
      if (!nextSeen.contains(offer.offerId)) nextSeen.add(offer.offerId);
    }
    final trimmed = nextSeen.length > _seenLimit
        ? nextSeen.sublist(nextSeen.length - _seenLimit)
        : nextSeen;

    return OfferInboxState(
      current: keepCurrent ?? (rest.isEmpty ? null : rest.first),
      queue: keepCurrent != null
          ? rest
          : (rest.isEmpty ? const [] : rest.sublist(1)),
      seen: trimmed,
      closed: closed,
    );
  }

  OfferInboxState expireStale({required DateTime now}) {
    var next = this;
    for (final offer in [?current, ...queue]) {
      if (!offer.expiresAt.isAfter(now)) {
        next = next.close(offer.offerId, OfferCloseReason.timeout);
      }
    }
    return next;
  }
}
