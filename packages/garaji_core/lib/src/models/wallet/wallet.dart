import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';
import '../enums/enums.dart';

part 'wallet.freezed.dart';
part 'wallet.g.dart';

@freezed
abstract class WalletSummary with _$WalletSummary {
  const factory WalletSummary({
    @NumFromJson() @Default(0) double balance,
    @Default('IQD') String currency,
    @NumFromJson() @Default(0) double pendingWithdrawals,
    @NumFromJson() @Default(0) double debtLimit,
    @BoolFromJson() @Default(false) bool isLocked,
    @NullableNumFromJson() double? minWithdrawalAmount,
  }) = _WalletSummary;

  factory WalletSummary.fromJson(Map<String, dynamic> json) =>
      _$WalletSummaryFromJson(json);

  const WalletSummary._();

  bool canAfford(num amount) => !isLocked && balance >= amount;
}

@freezed
abstract class LedgerEntry with _$LedgerEntry {
  const factory LedgerEntry({
    @IntFromJson() required int id,
    String? userType,
    @NullableIntFromJson() int? userId,
    @JsonKey(unknownEnumValue: LedgerDirection.unknown)
    required LedgerDirection direction,
    @IntFromJson() required int amount,
    @NullableNumFromJson() double? balanceBefore,
    @NumFromJson() @Default(0) double balanceAfter,
    @JsonKey(unknownEnumValue: LedgerReason.unknown)
    required LedgerReason reason,
    String? referenceType,
    @NullableIntFromJson() int? referenceId,
    @JsonKey(unknownEnumValue: LedgerStatus.unknown)
    @Default(LedgerStatus.completed)
    LedgerStatus status,
    String? description,
    @DateTimeIsoConverter() required DateTime createdAt,
  }) = _LedgerEntry;

  factory LedgerEntry.fromJson(Map<String, dynamic> json) =>
      _$LedgerEntryFromJson(json);

  const LedgerEntry._();

  bool get isCredit => direction.isCredit;

  int get signedAmount => isCredit ? amount : -amount;
}

@freezed
abstract class BankAccount with _$BankAccount {
  const factory BankAccount({
    @IntFromJson() required int id,
    required String bankName,
    required String accountNumber,
    required String accountName,
    @BoolFromJson() @Default(true) bool isActive,
  }) = _BankAccount;

  factory BankAccount.fromJson(Map<String, dynamic> json) =>
      _$BankAccountFromJson(json);
}

@freezed
abstract class RechargeRequest with _$RechargeRequest {
  const factory RechargeRequest({
    @IntFromJson() required int id,
    @IntFromJson() required int amount,
    String? bankName,
    @JsonKey(unknownEnumValue: RequestStatus.unknown)
    @Default(RequestStatus.pending)
    RequestStatus status,
    String? adminNotes,
    String? receiptUrl,
    @DateTimeIsoConverter() required DateTime createdAt,
  }) = _RechargeRequest;

  factory RechargeRequest.fromJson(Map<String, dynamic> json) =>
      _$RechargeRequestFromJson(json);
}

@freezed
abstract class WithdrawalRequest with _$WithdrawalRequest {
  const factory WithdrawalRequest({
    @IntFromJson() required int id,
    @IntFromJson() required int amount,
    required String bankName,
    required String accountNumber,
    required String accountHolder,
    @JsonKey(unknownEnumValue: RequestStatus.unknown)
    @Default(RequestStatus.pending)
    RequestStatus status,
    String? adminNotes,
    @DateTimeIsoConverter() required DateTime createdAt,
    @NullableDateTimeIsoConverter() DateTime? processedAt,
  }) = _WithdrawalRequest;

  factory WithdrawalRequest.fromJson(Map<String, dynamic> json) =>
      _$WithdrawalRequestFromJson(json);
}

@freezed
abstract class RechargeResult with _$RechargeResult {
  const factory RechargeResult({
    @IntFromJson() required int amount,
    @NumFromJson() required double balance,
  }) = _RechargeResult;

  factory RechargeResult.fromJson(Map<String, dynamic> json) =>
      _$RechargeResultFromJson(json);
}
