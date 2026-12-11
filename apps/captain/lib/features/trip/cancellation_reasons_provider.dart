import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

final captainCancellationReasonsProvider =
    FutureProvider<List<CancellationReason>>((ref) async {
  ref.keepAlive();
  return ref.read(contentApiProvider).cancellationReasons('captain');
});

final cancellationReasonsForProvider =
    FutureProvider.family<List<CancellationReason>, String>(
  (ref, audience) async {
    ref.keepAlive();
    return ref.read(contentApiProvider).cancellationReasons(audience);
  },
);
