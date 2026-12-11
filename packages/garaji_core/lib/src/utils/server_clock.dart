import 'package:flutter/foundation.dart';

class ServerClock extends ChangeNotifier {
  ServerClock({DateTime Function()? deviceNow})
      : _deviceNow = deviceNow ?? DateTime.now;

  final DateTime Function() _deviceNow;
  Duration _offset = Duration.zero;

  Duration get offset => _offset;

  DateTime now() => _deviceNow().add(_offset);

  Duration remainingUntil(DateTime instant) {
    final diff = instant.difference(now());
    return diff.isNegative ? Duration.zero : diff;
  }

  bool hasPassed(DateTime instant) => !now().isBefore(instant);

  void syncTo(DateTime serverTime) {
    final next = serverTime.difference(_deviceNow());
    if ((next - _offset).abs() < const Duration(seconds: 2)) return;
    _offset = next;
    notifyListeners();
  }

  @visibleForTesting
  void setOffset(Duration value) {
    _offset = value;
    notifyListeners();
  }
}
