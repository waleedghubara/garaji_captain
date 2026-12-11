import 'package:garaji_core/garaji_core.dart';

enum TripFetchOutcome {
  retry,

  leave,

  logout,
}

class TripPollingPolicy {
  const TripPollingPolicy._();

  static Duration? intervalFor(TripStatus status) =>
      status.isActive ? const Duration(seconds: 5) : null;

  static Duration presenceIntervalFor(TripStatus status) => status.isDriving
      ? const Duration(seconds: 5)
      : const Duration(seconds: 15);

  static const Duration maxBackoff = Duration(seconds: 60);

  static TripFetchOutcome classify(Object error) {
    if (error is! ApiException) return TripFetchOutcome.retry;
    if (error.isSessionExpired) return TripFetchOutcome.logout;
    if (error.statusCode == 404 || error.hasCode(ErrorCodes.notFound)) {
      return TripFetchOutcome.leave;
    }
    return TripFetchOutcome.retry;
  }
}
