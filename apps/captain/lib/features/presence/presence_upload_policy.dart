import 'package:garaji_core/garaji_core.dart';

enum UploadOutcome {
  accepted,

  authLost,

  dropBatch,

  retry,
}

class PresenceUploadPolicy {
  const PresenceUploadPolicy._();

  static Duration backoff(int consecutiveFailures) {
    if (consecutiveFailures <= 0) return const Duration(seconds: 5);
    final capped = consecutiveFailures.clamp(1, 5);
    final seconds = 5 << (capped - 1);
    return Duration(seconds: seconds > 60 ? 60 : seconds);
  }

  static UploadOutcome classify(Object error) {
    if (error is! ApiException) return UploadOutcome.retry;
    if (error.isNetwork) return UploadOutcome.retry;
    if (error.statusCode == 401) return UploadOutcome.authLost;
    if (error.statusCode >= 400 && error.statusCode < 500) {
      return UploadOutcome.dropBatch;
    }
    return UploadOutcome.retry;
  }
}
