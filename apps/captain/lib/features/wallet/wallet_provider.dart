import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../shared/paged_notifier.dart';
import '../home/captain_status_provider.dart';
import 'receipt_picker.dart';
import 'wallet_policy.dart';

sealed class WalletOutcome {
  const WalletOutcome();
}

class WalletSucceeded extends WalletOutcome {
  const WalletSucceeded({this.recharge});

  final RechargeResult? recharge;
}

class WalletRejected extends WalletOutcome {
  const WalletRejected(this.kind, this.messageAr, {this.field});

  final WalletRejection kind;
  final String messageAr;

  final String? field;
}

class WalletNotifier extends AsyncNotifier<WalletSummary> {
  StreamSubscription<PushEvent>? _push;

  @override
  Future<WalletSummary> build() async {
    _push = ref
        .read(pushBusProvider)
        .of<WalletUpdateEvent>()
        .listen((_) => unawaited(_onMoneyMoved(refreshStatus: false)));
    ref.onDispose(() => _push?.cancel());

    return ref.read(walletApiProvider).summary();
  }

  Future<String?> refresh() async {
    final previous = state.value;
    try {
      final next = await ref.read(walletApiProvider).summary();
      if (!ref.mounted) return null;
      state = AsyncValue.data(next);
      return null;
    } catch (error, stack) {
      if (!ref.mounted) return null;
      if (previous == null) state = AsyncValue.error(error, stack);
      return ErrorView.messageFor(error);
    }
  }

  Future<void> _onMoneyMoved({required bool refreshStatus}) async {
    ref.invalidate(ledgerProvider);
    if (refreshStatus && ref.exists(captainStatusProvider)) {
      unawaited(ref.read(captainStatusProvider.notifier).refresh());
    }
    await refresh();
  }

  Future<WalletOutcome> redeemCode(String raw) async {
    final code = WalletPolicy.normalizeCode(raw);
    if (!WalletPolicy.isCodeComplete(code)) {
      return WalletRejected(
        WalletRejection.validation,
        'الكود مكوّن من ${WalletPolicy.codeLength} أرقام',
        field: 'code',
      );
    }

    try {
      final result = await ref.read(walletApiProvider).redeemCode(code);
      if (ref.mounted) await _onMoneyMoved(refreshStatus: true);
      return WalletSucceeded(recharge: result);
    } on ApiException catch (error) {
      return _reject(error, codeField: true);
    }
  }

  Future<WalletOutcome> submitBankRecharge({
    required int? bankAccountId,
    required int? amount,
    required PickedReceipt? receipt,
  }) async {
    if (bankAccountId == null) {
      return const WalletRejected(
        WalletRejection.validation,
        'اختر الحساب الذي حوّلت إليه',
        field: 'bank_account_id',
      );
    }
    final amountError = WalletPolicy.bankRechargeAmountError(amount);
    if (amountError != null) {
      return WalletRejected(WalletRejection.validation, amountError,
          field: 'amount',);
    }
    final receiptError =
        WalletPolicy.receiptError(sizeBytes: receipt?.sizeBytes);
    if (receiptError != null) {
      return WalletRejected(WalletRejection.validation, receiptError,
          field: 'receipt',);
    }

    try {
      await ref.read(walletApiProvider).submitBankRecharge(
            bankAccountId: bankAccountId,
            amount: amount!,
            receiptPath: receipt!.path,
          );
      if (ref.mounted) ref.invalidate(rechargeRequestsProvider);
      return const WalletSucceeded();
    } on ApiException catch (error) {
      return _reject(error);
    }
  }

  Future<WalletOutcome> requestWithdrawal({
    required int? amount,
    required String bankName,
    required String accountNumber,
    required String accountHolder,
  }) async {
    final summary = state.value;
    if (summary == null) {
      return const WalletRejected(WalletRejection.other, 'أعد المحاولة');
    }

    final minimum = summary.minWithdrawalAmount?.round() ??
        ref.read(appConfigProvider).minWithdrawalAmount;
    final amountError = WalletPolicy.withdrawalError(
      amount: amount,
      balance: summary.balance,
      minimum: minimum,
    );
    if (amountError != null) {
      return WalletRejected(WalletRejection.validation, amountError,
          field: 'amount',);
    }
    final missing = _missingBankField(
      bankName: bankName,
      accountNumber: accountNumber,
      accountHolder: accountHolder,
    );
    if (missing != null) return missing;

    try {
      await ref.read(walletApiProvider).requestWithdrawal(
            amount: amount!,
            bankName: bankName.trim(),
            accountNumber: accountNumber.trim(),
            accountHolder: accountHolder.trim(),
          );
      if (ref.mounted) {
        ref.invalidate(withdrawalsProvider);
        await _onMoneyMoved(refreshStatus: true);
      }
      return const WalletSucceeded();
    } on ApiException catch (error) {
      return _reject(error);
    }
  }

  WalletRejected? _missingBankField({
    required String bankName,
    required String accountNumber,
    required String accountHolder,
  }) {
    if (bankName.trim().isEmpty) {
      return const WalletRejected(WalletRejection.validation,
          'أدخل اسم المصرف', field: 'bank_name',);
    }
    if (accountNumber.trim().isEmpty) {
      return const WalletRejected(WalletRejection.validation,
          'أدخل رقم الحساب', field: 'account_number',);
    }
    if (accountHolder.trim().isEmpty) {
      return const WalletRejected(WalletRejection.validation,
          'أدخل اسم صاحب الحساب', field: 'account_holder',);
    }
    return null;
  }

  WalletRejected _reject(ApiException error, {bool codeField = false}) {
    final kind = WalletPolicy.classify(error);

    if (kind == WalletRejection.validation) {
      final keys = error.errors?.keys;
      final field = (keys == null || keys.isEmpty) ? null : keys.first;
      return WalletRejected(
        kind,
        (field == null ? null : error.fieldError(field)) ?? error.messageAr,
        field: field == 'file' ? 'receipt' : field,
      );
    }

    final underCode = codeField &&
        (kind == WalletRejection.invalidCode ||
            kind == WalletRejection.codeUsed);
    return WalletRejected(
      kind,
      ErrorView.messageFor(error),
      field: underCode ? 'code' : null,
    );
  }
}

final walletProvider = AsyncNotifierProvider<WalletNotifier, WalletSummary>(
  WalletNotifier.new,
);

class LedgerNotifier extends PagedNotifier<LedgerEntry> {
  @override
  Future<Paginated<LedgerEntry>> fetch(int page) =>
      ref.read(walletApiProvider).ledger(page: page);

  @override
  Object keyOf(LedgerEntry item) => item.id;
}

final ledgerProvider =
    AsyncNotifierProvider<LedgerNotifier, PagedState<LedgerEntry>>(
  LedgerNotifier.new,
);

class RechargeRequestsNotifier extends PagedNotifier<RechargeRequest> {
  @override
  Future<Paginated<RechargeRequest>> fetch(int page) =>
      ref.read(walletApiProvider).rechargeRequests(page: page);

  @override
  Object keyOf(RechargeRequest item) => item.id;
}

final rechargeRequestsProvider = AsyncNotifierProvider<RechargeRequestsNotifier,
    PagedState<RechargeRequest>>(
  RechargeRequestsNotifier.new,
);

class WithdrawalsNotifier extends PagedNotifier<WithdrawalRequest> {
  @override
  Future<Paginated<WithdrawalRequest>> fetch(int page) =>
      ref.read(walletApiProvider).withdrawals(page: page);

  @override
  Object keyOf(WithdrawalRequest item) => item.id;
}

final withdrawalsProvider =
    AsyncNotifierProvider<WithdrawalsNotifier, PagedState<WithdrawalRequest>>(
  WithdrawalsNotifier.new,
);

final bankAccountsProvider = FutureProvider<List<BankAccount>>((ref) async {
  final accounts = await ref.read(walletApiProvider).bankAccounts();
  return accounts.where((account) => account.isActive).toList(growable: false);
});
