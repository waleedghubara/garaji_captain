import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../shared/paged_notifier.dart';
import 'mail_policy.dart';

final mailFeatureProvider =
    Provider<bool>((ref) => ref.watch(appConfigProvider).features.mail);

class AvailableMailNotifier extends AsyncNotifier<List<MailRequest>> {
  Poller? _poller;
  StreamSubscription<PushEvent>? _push;

  int? _accepting;
  int? get accepting => _accepting;

  @override
  Future<List<MailRequest>> build() async {
    _push = ref
        .read(pushBusProvider)
        .of<MailEvent>()
        .where((event) => event.type == 'mail_request_new')
        .listen((_) => unawaited(refresh()));
    ref.onDispose(() {
      _push?.cancel();
      _poller?.dispose();
    });
    return ref.read(mailApiProvider).available();
  }

  void startPolling() {
    _poller?.dispose();
    _poller = Poller(
      task: () async => refresh(),
      interval: () => MailPolicy.pollInterval,
    )..start(immediate: false);
  }

  void stopPolling() {
    _poller?.dispose();
    _poller = null;
  }

  Future<String?> refresh() async {
    try {
      final items = await ref.read(mailApiProvider).available();
      if (!ref.mounted) return null;
      state = AsyncValue.data(items);
      return null;
    } catch (error, stack) {
      if (!ref.mounted) return null;
      if (!state.hasValue) state = AsyncValue.error(error, stack);
      return ErrorView.messageFor(error);
    }
  }

  Future<MailOutcome> accept(int id) async {
    if (_accepting != null) {
      return const MailRejected('يُقبل طلبٌ آخر الآن — انتظر لحظة');
    }
    _accepting = id;
    _notify();
    try {
      final accepted = await ref.read(mailApiProvider).accept(id);
      if (!ref.mounted) return MailUpdated(accepted);
      _remove(id);
      ref.invalidate(myMailProvider);
      return MailUpdated(accepted);
    } catch (error) {
      if (!ref.mounted) return MailPolicy.outcomeOf(error);
      final outcome = MailPolicy.outcomeOf(error);
      if (outcome is MailTaken) {
        _remove(id);
        unawaited(refresh());
      }
      return outcome;
    } finally {
      _accepting = null;
      if (ref.mounted) _notify();
    }
  }

  void _remove(int id) {
    final current = state.value;
    if (current == null) return;
    state = AsyncValue.data(current.where((item) => item.id != id).toList());
  }

  void _notify() {
    final current = state.value;
    if (current != null) state = AsyncValue.data(List.of(current));
  }
}

final availableMailProvider =
    AsyncNotifierProvider<AvailableMailNotifier, List<MailRequest>>(
  AvailableMailNotifier.new,
);

enum MyMailFilter {
  all(null, 'الكل'),
  delivered('delivered', 'المسلَّمة'),
  cancelled('cancelled', 'الملغاة');

  const MyMailFilter(this.status, this.labelAr);

  final String? status;
  final String labelAr;
}

class MyMailNotifier extends PagedNotifier<MailRequest> {
  MyMailNotifier(this.filter);

  final MyMailFilter filter;

  @override
  Future<Paginated<MailRequest>> fetch(int page) => ref
      .read(mailApiProvider)
      .list(role: 'captain', status: filter.status, page: page);

  @override
  Object keyOf(MailRequest item) => item.id;
}

final myMailProvider =
    AsyncNotifierProvider.family<MyMailNotifier, PagedState<MailRequest>, MyMailFilter>(
  MyMailNotifier.new,
);

class MailDetailsNotifier extends AsyncNotifier<MailRequest> {
  MailDetailsNotifier(this.id);

  final int id;
  StreamSubscription<PushEvent>? _push;

  bool _busy = false;
  bool get busy => _busy;

  @override
  Future<MailRequest> build() async {
    _push = ref
        .read(pushBusProvider)
        .of<MailEvent>()
        .where((event) => event.mailRequestId == id)
        .listen((_) => unawaited(refresh()));
    ref.onDispose(() => _push?.cancel());
    return ref.read(mailApiProvider).byId(id);
  }

  Future<String?> refresh() async {
    try {
      final request = await ref.read(mailApiProvider).byId(id);
      if (!ref.mounted) return null;
      state = AsyncValue.data(request);
      return null;
    } catch (error, stack) {
      if (!ref.mounted) return null;
      if (!state.hasValue) state = AsyncValue.error(error, stack);
      return ErrorView.messageFor(error);
    }
  }

  Future<MailOutcome> step(MailTrackingStatus step) => _run(
        () => ref.read(mailApiProvider).updateStatus(id, status: step.value),
      );

  Future<MailOutcome> verify(String code) async {
    final outcome = await _run(() => ref.read(mailApiProvider).verify(id, code.trim()));
    if (outcome is MailUpdated) {
      ref.invalidate(myMailProvider);
    }
    return outcome;
  }

  Future<MailOutcome> release({int? reasonId, String? note}) async {
    final outcome = await _run(
      () => ref.read(mailApiProvider).cancel(id, reasonId: reasonId, note: note),
    );
    if (outcome is MailUpdated) {
      ref.invalidate(myMailProvider);
      ref.invalidate(availableMailProvider);
    }
    return outcome;
  }

  Future<MailOutcome> _run(Future<MailRequest> Function() call) async {
    if (_busy) return const MailRejected('يُنفَّذ إجراءٌ آخر الآن');
    _busy = true;
    _notify();
    try {
      final request = await call();
      if (ref.mounted) state = AsyncValue.data(request);
      return MailUpdated(request);
    } catch (error) {
      final outcome = MailPolicy.outcomeOf(error);
      if (outcome is MailRejected &&
          outcome.code == ErrorCodes.invalidTransition &&
          ref.mounted) {
        unawaited(refresh());
      }
      return outcome;
    } finally {
      _busy = false;
      if (ref.mounted) _notify();
    }
  }

  void _notify() {
    final current = state.value;
    if (current != null) state = AsyncValue.data(current);
  }
}

final mailDetailsProvider =
    AsyncNotifierProvider.family<MailDetailsNotifier, MailRequest, int>(
  MailDetailsNotifier.new,
);
