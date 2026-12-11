// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet.dart';

_WalletSummary _$WalletSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_WalletSummary',
      json,
      ($checkedConvert) {
        final val = _WalletSummary(
          balance: $checkedConvert(
            'balance',
            (v) => v == null ? 0 : const NumFromJson().fromJson(v),
          ),
          currency: $checkedConvert('currency', (v) => v as String? ?? 'IQD'),
          pendingWithdrawals: $checkedConvert(
            'pending_withdrawals',
            (v) => v == null ? 0 : const NumFromJson().fromJson(v),
          ),
          debtLimit: $checkedConvert(
            'debt_limit',
            (v) => v == null ? 0 : const NumFromJson().fromJson(v),
          ),
          isLocked: $checkedConvert(
            'is_locked',
            (v) => v == null ? false : const BoolFromJson().fromJson(v),
          ),
          minWithdrawalAmount: $checkedConvert(
            'min_withdrawal_amount',
            (v) => const NullableNumFromJson().fromJson(v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'pendingWithdrawals': 'pending_withdrawals',
        'debtLimit': 'debt_limit',
        'isLocked': 'is_locked',
        'minWithdrawalAmount': 'min_withdrawal_amount',
      },
    );

Map<String, dynamic> _$WalletSummaryToJson(_WalletSummary instance) =>
    <String, dynamic>{
      'balance': const NumFromJson().toJson(instance.balance),
      'currency': instance.currency,
      'pending_withdrawals': const NumFromJson().toJson(
        instance.pendingWithdrawals,
      ),
      'debt_limit': const NumFromJson().toJson(instance.debtLimit),
      'is_locked': const BoolFromJson().toJson(instance.isLocked),
      'min_withdrawal_amount': const NullableNumFromJson().toJson(
        instance.minWithdrawalAmount,
      ),
    };

_LedgerEntry _$LedgerEntryFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_LedgerEntry',
  json,
  ($checkedConvert) {
    final val = _LedgerEntry(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      userType: $checkedConvert('user_type', (v) => v as String?),
      userId: $checkedConvert(
        'user_id',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      direction: $checkedConvert(
        'direction',
        (v) => $enumDecode(
          _$LedgerDirectionEnumMap,
          v,
          unknownValue: LedgerDirection.unknown,
        ),
      ),
      amount: $checkedConvert('amount', (v) => const IntFromJson().fromJson(v)),
      balanceBefore: $checkedConvert(
        'balance_before',
        (v) => const NullableNumFromJson().fromJson(v),
      ),
      balanceAfter: $checkedConvert(
        'balance_after',
        (v) => v == null ? 0 : const NumFromJson().fromJson(v),
      ),
      reason: $checkedConvert(
        'reason',
        (v) => $enumDecode(
          _$LedgerReasonEnumMap,
          v,
          unknownValue: LedgerReason.unknown,
        ),
      ),
      referenceType: $checkedConvert('reference_type', (v) => v as String?),
      referenceId: $checkedConvert(
        'reference_id',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      status: $checkedConvert(
        'status',
        (v) =>
            $enumDecodeNullable(
              _$LedgerStatusEnumMap,
              v,
              unknownValue: LedgerStatus.unknown,
            ) ??
            LedgerStatus.completed,
      ),
      description: $checkedConvert('description', (v) => v as String?),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const DateTimeIsoConverter().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'userType': 'user_type',
    'userId': 'user_id',
    'balanceBefore': 'balance_before',
    'balanceAfter': 'balance_after',
    'referenceType': 'reference_type',
    'referenceId': 'reference_id',
    'createdAt': 'created_at',
  },
);

Map<String, dynamic> _$LedgerEntryToJson(
  _LedgerEntry instance,
) => <String, dynamic>{
  'id': const IntFromJson().toJson(instance.id),
  'user_type': instance.userType,
  'user_id': const NullableIntFromJson().toJson(instance.userId),
  'direction': _$LedgerDirectionEnumMap[instance.direction]!,
  'amount': const IntFromJson().toJson(instance.amount),
  'balance_before': const NullableNumFromJson().toJson(instance.balanceBefore),
  'balance_after': const NumFromJson().toJson(instance.balanceAfter),
  'reason': _$LedgerReasonEnumMap[instance.reason]!,
  'reference_type': instance.referenceType,
  'reference_id': const NullableIntFromJson().toJson(instance.referenceId),
  'status': _$LedgerStatusEnumMap[instance.status]!,
  'description': instance.description,
  'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
};

const _$LedgerDirectionEnumMap = {
  LedgerDirection.credit: 'credit',
  LedgerDirection.debit: 'debit',
  LedgerDirection.unknown: 'unknown',
};

const _$LedgerReasonEnumMap = {
  LedgerReason.commissionHold: 'commission_hold',
  LedgerReason.commissionConfirm: 'commission_confirm',
  LedgerReason.commissionRelease: 'commission_release',
  LedgerReason.rideHold: 'ride_hold',
  LedgerReason.rideCapture: 'ride_capture',
  LedgerReason.rideRelease: 'ride_release',
  LedgerReason.rechargeCode: 'recharge_code',
  LedgerReason.rechargeBank: 'recharge_bank',
  LedgerReason.withdrawalHold: 'withdrawal_hold',
  LedgerReason.withdrawalPaid: 'withdrawal_paid',
  LedgerReason.withdrawalRefund: 'withdrawal_refund',
  LedgerReason.adminAdjustment: 'admin_adjustment',
  LedgerReason.mailCommission: 'mail_commission',
  LedgerReason.mailPayment: 'mail_payment',
  LedgerReason.unknown: 'unknown',
};

const _$LedgerStatusEnumMap = {
  LedgerStatus.completed: 'completed',
  LedgerStatus.pending: 'pending',
  LedgerStatus.reversed: 'reversed',
  LedgerStatus.unknown: 'unknown',
};

_BankAccount _$BankAccountFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_BankAccount',
  json,
  ($checkedConvert) {
    final val = _BankAccount(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      bankName: $checkedConvert('bank_name', (v) => v as String),
      accountNumber: $checkedConvert('account_number', (v) => v as String),
      accountName: $checkedConvert('account_name', (v) => v as String),
      isActive: $checkedConvert(
        'is_active',
        (v) => v == null ? true : const BoolFromJson().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'bankName': 'bank_name',
    'accountNumber': 'account_number',
    'accountName': 'account_name',
    'isActive': 'is_active',
  },
);

Map<String, dynamic> _$BankAccountToJson(_BankAccount instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'bank_name': instance.bankName,
      'account_number': instance.accountNumber,
      'account_name': instance.accountName,
      'is_active': const BoolFromJson().toJson(instance.isActive),
    };

_RechargeRequest _$RechargeRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_RechargeRequest',
      json,
      ($checkedConvert) {
        final val = _RechargeRequest(
          id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
          amount: $checkedConvert(
            'amount',
            (v) => const IntFromJson().fromJson(v),
          ),
          bankName: $checkedConvert('bank_name', (v) => v as String?),
          status: $checkedConvert(
            'status',
            (v) =>
                $enumDecodeNullable(
                  _$RequestStatusEnumMap,
                  v,
                  unknownValue: RequestStatus.unknown,
                ) ??
                RequestStatus.pending,
          ),
          adminNotes: $checkedConvert('admin_notes', (v) => v as String?),
          receiptUrl: $checkedConvert('receipt_url', (v) => v as String?),
          createdAt: $checkedConvert(
            'created_at',
            (v) => const DateTimeIsoConverter().fromJson(v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'bankName': 'bank_name',
        'adminNotes': 'admin_notes',
        'receiptUrl': 'receipt_url',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$RechargeRequestToJson(_RechargeRequest instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'amount': const IntFromJson().toJson(instance.amount),
      'bank_name': instance.bankName,
      'status': _$RequestStatusEnumMap[instance.status]!,
      'admin_notes': instance.adminNotes,
      'receipt_url': instance.receiptUrl,
      'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
    };

const _$RequestStatusEnumMap = {
  RequestStatus.pending: 'pending',
  RequestStatus.approved: 'approved',
  RequestStatus.rejected: 'rejected',
  RequestStatus.paid: 'paid',
  RequestStatus.unknown: 'unknown',
};

_WithdrawalRequest _$WithdrawalRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_WithdrawalRequest',
      json,
      ($checkedConvert) {
        final val = _WithdrawalRequest(
          id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
          amount: $checkedConvert(
            'amount',
            (v) => const IntFromJson().fromJson(v),
          ),
          bankName: $checkedConvert('bank_name', (v) => v as String),
          accountNumber: $checkedConvert('account_number', (v) => v as String),
          accountHolder: $checkedConvert('account_holder', (v) => v as String),
          status: $checkedConvert(
            'status',
            (v) =>
                $enumDecodeNullable(
                  _$RequestStatusEnumMap,
                  v,
                  unknownValue: RequestStatus.unknown,
                ) ??
                RequestStatus.pending,
          ),
          adminNotes: $checkedConvert('admin_notes', (v) => v as String?),
          createdAt: $checkedConvert(
            'created_at',
            (v) => const DateTimeIsoConverter().fromJson(v),
          ),
          processedAt: $checkedConvert(
            'processed_at',
            (v) => const NullableDateTimeIsoConverter().fromJson(v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'bankName': 'bank_name',
        'accountNumber': 'account_number',
        'accountHolder': 'account_holder',
        'adminNotes': 'admin_notes',
        'createdAt': 'created_at',
        'processedAt': 'processed_at',
      },
    );

Map<String, dynamic> _$WithdrawalRequestToJson(_WithdrawalRequest instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'amount': const IntFromJson().toJson(instance.amount),
      'bank_name': instance.bankName,
      'account_number': instance.accountNumber,
      'account_holder': instance.accountHolder,
      'status': _$RequestStatusEnumMap[instance.status]!,
      'admin_notes': instance.adminNotes,
      'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
      'processed_at': const NullableDateTimeIsoConverter().toJson(
        instance.processedAt,
      ),
    };

_RechargeResult _$RechargeResultFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_RechargeResult', json, ($checkedConvert) {
  final val = _RechargeResult(
    amount: $checkedConvert('amount', (v) => const IntFromJson().fromJson(v)),
    balance: $checkedConvert('balance', (v) => const NumFromJson().fromJson(v)),
  );
  return val;
});

Map<String, dynamic> _$RechargeResultToJson(_RechargeResult instance) =>
    <String, dynamic>{
      'amount': const IntFromJson().toJson(instance.amount),
      'balance': const NumFromJson().toJson(instance.balance),
    };
