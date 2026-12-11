import 'dart:async';

import 'push_event.dart';

class PushBus {
  final StreamController<PushEvent> _controller =
      StreamController<PushEvent>.broadcast();

  Stream<PushEvent> get stream => _controller.stream;

  bool get hasListeners => _controller.hasListener;

  Stream<T> of<T extends PushEvent>() => _controller.stream.whereType<T>();

  void emit(PushEvent event) {
    if (_controller.isClosed) return;
    _controller.add(event);
  }

  Future<void> dispose() => _controller.close();
}

extension _WhereType<T> on Stream<T> {
  Stream<R> whereType<R>() =>
      where((event) => event is R).cast<R>();
}
