import 'package:flutter/material.dart';

import '../../models/enums/enums.dart';
import '../../theme/garaji_palette.dart';

class StatusLabels {
  const StatusLabels._();

  static String rideForRider(RideStatus status) => switch (status) {
        RideStatus.scheduled => 'مجدولة',
        RideStatus.searching => 'جاري البحث عن كابتن',
        RideStatus.accepted => 'تم قبول رحلتك',
        RideStatus.waitingDeparture => 'بانتظار الانطلاق',
        RideStatus.headingTo => 'الكابتن في الطريق إليك',
        RideStatus.arrived => 'الكابتن بانتظارك',
        RideStatus.onboard => 'في السيارة',
        RideStatus.inProgress => 'الرحلة جارية',
        RideStatus.completed => 'مكتملة',
        RideStatus.expired => 'لا يوجد كابتن متاح',
        RideStatus.cancelledByRider => 'ألغيتها',
        RideStatus.cancelledByCaptain => 'ألغاها الكابتن',
        RideStatus.cancelledByAdmin => 'ألغتها الإدارة',
        RideStatus.noShow => 'لم تحضر',
        RideStatus.unknown => '—',
      };

  static String rideForCaptain(RideStatus status) => switch (status) {
        RideStatus.scheduled => 'مجدولة',
        RideStatus.searching => 'بانتظار القبول',
        RideStatus.accepted => 'مقبولة',
        RideStatus.waitingDeparture => 'بانتظار الانطلاق',
        RideStatus.headingTo => 'متوجه إلى الراكب',
        RideStatus.arrived => 'وصلت',
        RideStatus.onboard => 'الراكب صعد',
        RideStatus.inProgress => 'جارية',
        RideStatus.completed => 'مكتملة',
        RideStatus.expired => 'منتهية',
        RideStatus.cancelledByRider => 'ألغاها الراكب',
        RideStatus.cancelledByCaptain => 'ألغيتها',
        RideStatus.cancelledByAdmin => 'ألغتها الإدارة',
        RideStatus.noShow => 'لم يحضر',
        RideStatus.unknown => '—',
      };

  static String trip(TripStatus status) => switch (status) {
        TripStatus.open => 'مفتوحة للحجز',
        TripStatus.departed => 'انطلقت',
        TripStatus.inProgress => 'جارية',
        TripStatus.completed => 'مكتملة',
        TripStatus.cancelled => 'ملغاة',
        TripStatus.unknown => '—',
      };

  static String captainMode(CaptainMode mode) => switch (mode) {
        CaptainMode.offline => 'غير متصل',
        CaptainMode.fullCar => 'سيارة كاملة',
        CaptainMode.seats => 'مقاعد',
        CaptainMode.unknown => '—',
      };

  static String approval(ApprovalStatus status) => switch (status) {
        ApprovalStatus.pending => 'قيد المراجعة',
        ApprovalStatus.approved => 'معتمدة',
        ApprovalStatus.rejected => 'مرفوضة',
        ApprovalStatus.unknown => '—',
      };

  static String account(AccountStatus status) => switch (status) {
        AccountStatus.pending => 'قيد المراجعة',
        AccountStatus.approved => 'معتمد',
        AccountStatus.rejected => 'مرفوض',
        AccountStatus.unknown => '—',
      };

  static String request(RequestStatus status) => switch (status) {
        RequestStatus.pending => 'قيد المراجعة',
        RequestStatus.approved => 'معتمد',
        RequestStatus.rejected => 'مرفوض',
        RequestStatus.paid => 'مدفوع',
        RequestStatus.unknown => '—',
      };

  static String ticket(TicketStatus status) => switch (status) {
        TicketStatus.open => 'مفتوحة',
        TicketStatus.inProgress => 'قيد المعالجة',
        TicketStatus.resolved => 'تم الحل',
        TicketStatus.closed => 'مغلقة',
        TicketStatus.unknown => '—',
      };

  static String mail(MailStatus status) => switch (status) {
        MailStatus.pending => 'بانتظار كابتن',
        MailStatus.accepted => 'تم القبول',
        MailStatus.pickedUp => 'تم الاستلام',
        MailStatus.delivered => 'تم التسليم',
        MailStatus.cancelled => 'ملغى',
        MailStatus.unknown => '—',
      };

  static String payment(PaymentMethod method) => switch (method) {
        PaymentMethod.cash => 'نقداً',
        PaymentMethod.wallet => 'المحفظة',
        PaymentMethod.unknown => '—',
      };

  static String paymentParty(PaymentParty party) => switch (party) {
        PaymentParty.sender => 'المرسل',
        PaymentParty.receiver => 'المستلم',
        PaymentParty.unknown => '—',
      };

  static String mailTracking(MailTrackingStatus status) => switch (status) {
        MailTrackingStatus.headingToPickup => 'متوجه للاستلام',
        MailTrackingStatus.arrivedAtPickup => 'وصلت لنقطة الاستلام',
        MailTrackingStatus.pickedUp => 'تم الاستلام',
        MailTrackingStatus.headingToDelivery => 'متوجه للتسليم',
        MailTrackingStatus.arrivedAtDelivery => 'وصلت لنقطة التسليم',
        MailTrackingStatus.unknown => '—',
      };

  static Color mailColor(MailStatus status, [GarajiPalette palette = GarajiPalette.brandLight]) => switch (status) {
        MailStatus.pending => palette.info,
        MailStatus.accepted => palette.statusActive,
        MailStatus.pickedUp => palette.warning,
        MailStatus.delivered => palette.success,
        MailStatus.cancelled => palette.error,
        MailStatus.unknown => palette.hint,
      };

  static String ledgerReason(LedgerReason reason) => switch (reason) {
        LedgerReason.commissionHold => 'حجز عمولة',
        LedgerReason.commissionConfirm => 'عمولة رحلة',
        LedgerReason.commissionRelease => 'إرجاع عمولة',
        LedgerReason.rideHold => 'حجز رحلة',
        LedgerReason.rideCapture => 'أرباح رحلة',
        LedgerReason.rideRelease => 'استرجاع رحلة',
        LedgerReason.rechargeCode => 'شحن بكود',
        LedgerReason.rechargeBank => 'شحن بنكي',
        LedgerReason.withdrawalHold => 'حجز سحب',
        LedgerReason.withdrawalPaid => 'سحب مدفوع',
        LedgerReason.withdrawalRefund => 'إرجاع سحب',
        LedgerReason.adminAdjustment => 'تعديل إداري',
        LedgerReason.mailCommission => 'عمولة بريد',
        LedgerReason.mailPayment => 'دفعة بريد',
        LedgerReason.unknown => 'حركة',
      };

  static Color rideColor(RideStatus status, [GarajiPalette palette = GarajiPalette.brandLight]) {
    if (status.isCancelled || status == RideStatus.noShow) {
      return palette.statusCancelled;
    }
    if (status == RideStatus.completed) return palette.statusCompleted;
    if (status == RideStatus.expired) return palette.hint;
    if (status.isSearching) return palette.statusSearching;
    return palette.statusActive;
  }

  static Color accountColor(AccountStatus status, [GarajiPalette palette = GarajiPalette.brandLight]) => switch (status) {
        AccountStatus.approved => palette.success,
        AccountStatus.rejected => palette.error,
        AccountStatus.pending => palette.warning,
        AccountStatus.unknown => palette.hint,
      };

  static Color approvalColor(ApprovalStatus status, [GarajiPalette palette = GarajiPalette.brandLight]) => switch (status) {
        ApprovalStatus.approved => palette.success,
        ApprovalStatus.rejected => palette.error,
        _ => palette.warning,
      };

  static Color ticketColor(TicketStatus status, [GarajiPalette palette = GarajiPalette.brandLight]) => switch (status) {
        TicketStatus.open => palette.info,
        TicketStatus.inProgress => palette.warning,
        TicketStatus.resolved => palette.success,
        TicketStatus.closed || TicketStatus.unknown => palette.hint,
      };

  static Color requestColor(RequestStatus status, [GarajiPalette palette = GarajiPalette.brandLight]) => switch (status) {
        RequestStatus.paid => palette.success,
        RequestStatus.approved => palette.info,
        RequestStatus.rejected => palette.error,
        RequestStatus.pending || RequestStatus.unknown => palette.warning,
      };
}
