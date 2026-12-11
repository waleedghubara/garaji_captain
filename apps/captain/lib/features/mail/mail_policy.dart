import 'package:garaji_core/garaji_core.dart';

sealed class MailOutcome {
  const MailOutcome();
}

class MailUpdated extends MailOutcome {
  const MailUpdated(this.request);

  final MailRequest request;
}

class MailTaken extends MailOutcome {
  const MailTaken();
}

class MailWrongCode extends MailOutcome {
  const MailWrongCode();
}

class MailRejected extends MailOutcome {
  const MailRejected(this.messageAr, {this.code});

  final String messageAr;
  final String? code;
}

class MailPolicy {
  const MailPolicy._();

  static const Duration pollInterval = Duration(seconds: 15);

  static const int codeLength = 6;
  static const int minCodeLength = 4;

  static MailTrackingStatus? nextStep(MailRequest request) {
    switch (request.status) {
      case MailStatus.accepted:
        return switch (request.trackingStatus) {
          null || MailTrackingStatus.unknown => MailTrackingStatus.headingToPickup,
          MailTrackingStatus.headingToPickup => MailTrackingStatus.arrivedAtPickup,
          MailTrackingStatus.arrivedAtPickup => MailTrackingStatus.pickedUp,
          _ => MailTrackingStatus.headingToPickup,
        };
      case MailStatus.pickedUp:
        return switch (request.trackingStatus) {
          MailTrackingStatus.headingToDelivery => MailTrackingStatus.arrivedAtDelivery,
          MailTrackingStatus.arrivedAtDelivery => null,
          _ => MailTrackingStatus.headingToDelivery,
        };
      case MailStatus.pending:
      case MailStatus.delivered:
      case MailStatus.cancelled:
      case MailStatus.unknown:
        return null;
    }
  }

  static bool canPickUp(MailRequest request) =>
      request.status == MailStatus.accepted &&
      nextStep(request) != MailTrackingStatus.pickedUp;

  static bool canVerify(MailRequest request) => request.status == MailStatus.pickedUp;

  static bool verifyIsPrimary(MailRequest request) =>
      canVerify(request) &&
      request.trackingStatus == MailTrackingStatus.arrivedAtDelivery;

  static bool canRelease(MailRequest request, [CancelRules rules = CancelRules.defaults]) =>
      request.canCancelBy(rules, CancelActor.captain);

  static RidePoint navigationTarget(MailRequest request) =>
      request.status == MailStatus.pickedUp ? request.dropoff : request.pickup;

  static String navigationLabel(MailRequest request) =>
      request.status == MailStatus.pickedUp ? 'الملاحة إلى التسليم' : 'الملاحة إلى الاستلام';

  static String stepLabel(MailTrackingStatus step) => switch (step) {
        MailTrackingStatus.headingToPickup => 'متوجه للاستلام',
        MailTrackingStatus.arrivedAtPickup => 'وصلت',
        MailTrackingStatus.pickedUp => 'تم الاستلام',
        MailTrackingStatus.headingToDelivery => 'متوجه للتسليم',
        MailTrackingStatus.arrivedAtDelivery => 'وصلت للتسليم',
        MailTrackingStatus.unknown => '—',
      };

  static String payerLabel(MailRequest request) {
    if (request.paymentMethod.isWallet) return 'من محفظة الراكب';
    return 'نقداً من ${StatusLabels.paymentParty(request.paymentParty)}';
  }

  static String commissionExplanation(MailRequest request) {
    final commission = request.commissionAmount;
    final earnings = request.captainEarnings;
    if (commission == null || earnings == null) {
      return 'العمولة والصافي يحدّدهما الخادم عند القبول.';
    }
    if (request.paymentMethod.isWallet) {
      return 'الدفع من محفظة الراكب: يُضاف إلى محفظتك ${Money.iqd(earnings)} عند '
          'التسليم (بعد عمولة ${Money.iqd(commission)}).';
    }
    return 'تستلم ${Money.iqd(request.price)} نقداً من '
        '${StatusLabels.paymentParty(request.paymentParty)}، وتُخصم عمولة '
        '${Money.iqd(commission)} من محفظتك عند التسليم — صافيك ${Money.iqd(earnings)}.';
  }

  static String routeLabel(MailRequest request) {
    final from = request.fromGovernorate?.nameAr ?? request.pickup.address ?? '—';
    final to = request.toGovernorate?.nameAr ?? request.dropoff.address ?? '—';
    return '$from ← $to';
  }

  static MailOutcome outcomeOf(Object error) {
    if (error is ApiException) {
      if (error.hasCode(ErrorCodes.alreadyTaken)) return const MailTaken();
      if (error.hasCode(ErrorCodes.invalidCode)) return const MailWrongCode();
      if (error.hasCode(ErrorCodes.rateLimited)) {
        final after = error.retryAfter;
        return MailRejected(
          after == null
              ? ErrorView.messageFor(error)
              : 'محاولات كثيرة — حاول بعد ${after.inSeconds} ثانية',
          code: ErrorCodes.rateLimited,
        );
      }
      return MailRejected(ErrorView.messageFor(error), code: error.errorCode);
    }
    return MailRejected(ErrorView.messageFor(error));
  }

  static ({String title, String message}) availableEmpty({
    required CaptainMode mode,
    required bool servesMail,
  }) {
    if (!servesMail) {
      return (
        title: 'مركبتك لا تعمل بالبريد',
        message: 'الإدارة تحدّد ما تعمل به كلُّ مركبة — راجعها إن أردت توصيل البريد.',
      );
    }
    return switch (mode) {
      CaptainMode.seats => (
          title: 'لا طلبات بريد على مسارك الآن',
          message: 'بوضع المقاعد تصلك طلباتُ مسارك المحدّد وحده، ويصلك إشعارٌ بها.',
        ),
      CaptainMode.fullCar => (
          title: 'لا طلبات بريد متاحة الآن',
          message: 'تظهر هنا طلبات محافظتك فور إنشائها، ويصلك إشعارٌ بها.',
        ),
      _ => (
          title: 'أنت غير متصل',
          message: 'اتّصل بسيارة كاملة أو مقاعد لتصلك طلبات البريد.',
        ),
    };
  }

  static const String releasedMessageAr =
      'تم إلغاء القبول — عاد الطلب متاحاً للكباتن الآخرين';

  static const String takenMessageAr = 'تم قبول الطلب من كابتن آخر';

  static bool isSubmittableCode(String code) {
    final trimmed = code.trim();
    return trimmed.length >= minCodeLength &&
        trimmed.length <= 10 &&
        RegExp(r'^[0-9]+$').hasMatch(trimmed);
  }
}
