import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

abstract class ConnectivityWatcher {
  const ConnectivityWatcher();

  Stream<bool> get online;
}

class PlusConnectivityWatcher extends ConnectivityWatcher {
  PlusConnectivityWatcher({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  @override
  Stream<bool> get online async* {
    yield isOnline(await _connectivity.checkConnectivity());
    yield* _connectivity.onConnectivityChanged.map(isOnline);
  }

  static bool isOnline(List<ConnectivityResult> results) =>
      results.isNotEmpty &&
      results.any((result) => result != ConnectivityResult.none);
}

class ManualConnectivity extends ConnectivityWatcher {
  ManualConnectivity([this._online = true]);

  bool _online;
  final _changes = StreamController<bool>.broadcast();

  bool get isOnline => _online;

  @override
  Stream<bool> get online async* {
    yield _online;
    yield* _changes.stream;
  }

  void set(bool online) {
    if (online == _online) return;
    _online = online;
    _changes.add(online);
  }

  Future<void> dispose() => _changes.close();
}
