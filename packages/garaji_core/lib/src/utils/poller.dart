import 'dart:async';

import 'package:flutter/widgets.dart';

class Poller {
  Poller({
    required Future<void> Function() task,
    required Duration Function() interval,
    this.maxBackoff = const Duration(seconds: 60),
    this.onError,
  })  : _task = task,
        _interval = interval;
  // ignore_for_file: prefer_initializing_formals

  final Future<void> Function() _task;
  final Duration Function() _interval;
  final Duration maxBackoff;
  final void Function(Object error, StackTrace stack)? onError;

  Timer? _timer;
  bool _running = false;
  bool _inFlight = false;
  int _failures = 0;

  bool get isRunning => _running;

  void start({bool immediate = true}) {
    if (_running) return;
    _running = true;
    _failures = 0;
    if (immediate) {
      unawaited(_tick());
    } else {
      _schedule();
    }
  }

  void stop() {
    _running = false;
    _timer?.cancel();
    _timer = null;
  }

  void pokeNow() {
    if (!_running) return;
    _timer?.cancel();
    unawaited(_tick());
  }

  Future<void> _tick() async {
    if (!_running || _inFlight) return;
    _inFlight = true;
    try {
      await _task();
      _failures = 0;
    } catch (error, stack) {
      _failures++;
      onError?.call(error, stack);
    } finally {
      _inFlight = false;
      _schedule();
    }
  }

  void _schedule() {
    if (!_running) return;
    _timer?.cancel();
    _timer = Timer(_nextDelay(), _tick);
  }

  Duration _nextDelay() {
    final base = _interval();
    if (_failures == 0) return base;
    final factor = 1 << (_failures.clamp(1, 6) - 1);
    final backed = base * factor;
    return backed > maxBackoff ? maxBackoff : backed;
  }

  void dispose() => stop();
}

class LifecycleObserver extends ChangeNotifier with WidgetsBindingObserver {
  LifecycleObserver() {
    WidgetsBinding.instance.addObserver(this);
    _state = WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed;
  }

  AppLifecycleState _state = AppLifecycleState.resumed;
  AppLifecycleState get state => _state;
  bool get isResumed => _state == AppLifecycleState.resumed;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_state == state) return;
    _state = state;
    notifyListeners();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
