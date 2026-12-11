import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'mail_policy.dart';
import 'mail_provider.dart';

class MailOfferState {
  const MailOfferState({
    this.current,
    this.queue = const [],
    this.closed = const {},
  });

  final MailRequest? current;

  final List<MailRequest> queue;

  final Set<int> closed;

  bool get isEmpty => current == null && queue.isEmpty;

  MailRequest? find(int id) {
    if (current?.id == id) return current;
    for (final request in queue) {
      if (request.id == id) return request;
    }
    return null;
  }

  MailOfferState offer(MailRequest request) {
    if (closed.contains(request.id) || find(request.id) != null) return this;
    if (request.status != MailStatus.pending) return this;
    if (current == null) {
      return MailOfferState(current: request, queue: queue, closed: closed);
    }
    return MailOfferState(current: current, queue: [...queue, request], closed: closed);
  }

  MailOfferState close(int id) {
    final rest = queue.where((request) => request.id != id).toList();
    final closingCurrent = current?.id == id;
    return MailOfferState(
      current: closingCurrent ? (rest.isEmpty ? null : rest.first) : current,
      queue: closingCurrent ? (rest.isEmpty ? const [] : rest.sublist(1)) : rest,
      closed: {...closed, id},
    );
  }

  MailOfferState retain(List<MailRequest> available) {
    final byId = {for (final request in available) request.id: request};
    var next = this;
    for (final request in [?current, ...queue]) {
      if (!byId.containsKey(request.id)) next = next.close(request.id);
    }
    MailRequest? fresh(MailRequest? request) => request == null ? null : (byId[request.id] ?? request);
    return MailOfferState(
      current: fresh(next.current),
      queue: [for (final request in next.queue) fresh(request)!],
      closed: next.closed,
    );
  }
}

class MailOfferNotifier extends Notifier<MailOfferState> {
  StreamSubscription<PushEvent>? _push;

  final Set<int> _announced = {};

  @override
  MailOfferState build() {
    _push = ref
        .read(pushBusProvider)
        .of<MailEvent>()
        .where((event) => event.type == 'mail_request_new')
        .listen((event) {
      final id = event.mailRequestId;
      if (id != null) unawaited(announce(id));
    });
    ref.onDispose(() => _push?.cancel());
    return const MailOfferState();
  }

  bool get _enabled =>
      ref.read(mailFeatureProvider) && ref.read(authStateProvider).isAuthenticated;

  Future<void> announce(int id) async {
    if (!_enabled || state.closed.contains(id)) return;
    _announced.add(id);
    await refresh();
  }

  Future<void> refresh() async {
    if (!_enabled) return;
    try {
      final available = await ref.read(mailApiProvider).available();
      if (!ref.mounted) return;
      var next = state.retain(available);
      for (final request in available) {
        if (_announced.contains(request.id)) next = next.offer(request);
      }
      final live = {for (final request in available) request.id};
      _announced.removeWhere((id) => !live.contains(id) && next.find(id) == null);
      state = next;
    } catch (_) {
    }
  }

  void ignore(int id) => state = state.close(id);

  Future<MailOutcome> accept(int id) async {
    try {
      final accepted = await ref.read(mailApiProvider).accept(id);
      if (!ref.mounted) return MailUpdated(accepted);
      state = state.close(id);
      _afterChange();
      return MailUpdated(accepted);
    } catch (error) {
      final outcome = MailPolicy.outcomeOf(error);
      if (outcome is MailTaken && ref.mounted) {
        state = state.close(id);
        _afterChange();
      }
      return outcome;
    }
  }

  void _afterChange() {
    if (ref.exists(availableMailProvider)) ref.invalidate(availableMailProvider);
    ref.invalidate(myMailProvider);
  }
}

final mailOfferProvider = NotifierProvider<MailOfferNotifier, MailOfferState>(
  MailOfferNotifier.new,
);
