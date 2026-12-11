import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

enum WalletRejection {
  invalidCode,

  codeUsed,

  validation,

  network,

  other,
}

class WalletPolicy {
  const WalletPolicy._();

  static const int codeLength = 10;

  static const int minBankRechargeAmount = 1000;

  static const int maxReceiptBytes = 5 * 1024 * 1024;

  static const String enterAmount = 'أدخل المبلغ';

  static const String overBalance = 'المبلغ أكبر من رصيدك المتاح';

  static String lockMessage(WalletSummary summary) =>
      'محفظتك مقفلة: الرصيد أقل من -${Money.iqd(summary.debtLimit)}';

  static String? lockMessageFor(WalletSummary summary) =>
      summary.isLocked ? lockMessage(summary) : null;

  static String normalizeCode(String raw) => ArabicDigits.toWestern(raw)
      .replaceAll(RegExp('[^0-9A-Za-z]'), '')
      .toUpperCase();

  static bool isCodeComplete(String normalized) =>
      normalized.length == codeLength;

  static int? parseAmount(String raw) {
    final digits =
        ArabicDigits.toWestern(raw).replaceAll(RegExp('[^0-9]'), '');
    if (digits.isEmpty) return null;
    return int.tryParse(digits);
  }

  static int minimumWithdrawal(WalletSummary summary, {required int fallback}) =>
      summary.minWithdrawalAmount?.round() ?? fallback;

  static int maxWithdrawable(WalletSummary summary) =>
      summary.balance <= 0 ? 0 : summary.balance.floor();

  static bool canWithdraw(WalletSummary summary, {required int minimum}) =>
      maxWithdrawable(summary) >= minimum;

  static String minWithdrawalMessage(int minimum) =>
      'أدنى مبلغ للسحب ${Money.iqd(minimum)}';

  static String? withdrawalError({
    required int? amount,
    required double balance,
    required int minimum,
  }) {
    if (amount == null || amount <= 0) return enterAmount;
    if (amount < minimum) return minWithdrawalMessage(minimum);
    if (amount > balance) return overBalance;
    return null;
  }

  static String? bankRechargeAmountError(int? amount) {
    if (amount == null || amount <= 0) return enterAmount;
    if (amount < minBankRechargeAmount) {
      return 'أدنى مبلغ للشحن ${Money.iqd(minBankRechargeAmount)}';
    }
    return null;
  }

  static String? receiptError({required int? sizeBytes}) {
    if (sizeBytes == null) return 'أرفق صورة الوصل';
    if (sizeBytes > maxReceiptBytes) {
      return 'حجم الصورة أكبر من 5 م.ب — اختر صورة أصغر';
    }
    return null;
  }

  static WalletRejection classify(Object error) {
    if (error is! ApiException) return WalletRejection.other;
    if (error.isNetwork) return WalletRejection.network;

    return switch (error.errorCode) {
      ErrorCodes.invalidCode => WalletRejection.invalidCode,
      ErrorCodes.codeUsed => WalletRejection.codeUsed,
      ErrorCodes.validation => WalletRejection.validation,
      _ => WalletRejection.other,
    };
  }
}

class LedgerPresentation {
  const LedgerPresentation._();

  static String amountText(LedgerEntry entry) {
    if (entry.amount == 0) return Money.iqd(0);
    return entry.isCredit
        ? '+${Money.iqd(entry.amount)}'
        : Money.iqd(-entry.amount);
  }

  static Color color(
    LedgerEntry entry, {
    required Color muted,
    required GarajiPalette palette,
  }) {
    if (entry.status == LedgerStatus.reversed || entry.amount == 0) {
      return muted;
    }
    return entry.isCredit ? palette.success : palette.error;
  }

  static IconData icon(LedgerEntry entry) => switch (entry.reason) {
        LedgerReason.rechargeCode ||
        LedgerReason.rechargeBank =>
          Icons.add_card_outlined,
        LedgerReason.withdrawalHold ||
        LedgerReason.withdrawalPaid ||
        LedgerReason.withdrawalRefund =>
          Icons.account_balance_outlined,
        LedgerReason.commissionHold ||
        LedgerReason.commissionConfirm ||
        LedgerReason.commissionRelease ||
        LedgerReason.mailCommission =>
          Icons.percent,
        LedgerReason.rideCapture ||
        LedgerReason.mailPayment =>
          Icons.payments_outlined,
        LedgerReason.adminAdjustment => Icons.admin_panel_settings_outlined,
        LedgerReason.rideHold ||
        LedgerReason.rideRelease ||
        LedgerReason.unknown =>
          Icons.swap_horiz,
      };

  static String? statusLabel(LedgerEntry entry) => switch (entry.status) {
        LedgerStatus.pending => 'معلّق',
        LedgerStatus.reversed => 'معكوس',
        LedgerStatus.completed || LedgerStatus.unknown => null,
      };
}
