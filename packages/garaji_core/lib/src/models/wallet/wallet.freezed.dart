// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$WalletSummary {
@NumFromJson() double get balance; String get currency;@NumFromJson() double get pendingWithdrawals;@NumFromJson() double get debtLimit;@BoolFromJson() bool get isLocked;@NullableNumFromJson() double? get minWithdrawalAmount;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletSummaryCopyWith<WalletSummary> get copyWith => _$WalletSummaryCopyWithImpl<WalletSummary>(this as WalletSummary, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as WalletSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletSummary&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.pendingWithdrawals, _this.pendingWithdrawals) || other.pendingWithdrawals == _this.pendingWithdrawals)&&(identical(other.debtLimit, _this.debtLimit) || other.debtLimit == _this.debtLimit)&&(identical(other.isLocked, _this.isLocked) || other.isLocked == _this.isLocked)&&(identical(other.minWithdrawalAmount, _this.minWithdrawalAmount) || other.minWithdrawalAmount == _this.minWithdrawalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WalletSummary;
  return Object.hash(runtimeType,_this.balance,_this.currency,_this.pendingWithdrawals,_this.debtLimit,_this.isLocked,_this.minWithdrawalAmount);
}

@override
String toString() {
  final _this = this as WalletSummary;
  return 'WalletSummary(balance: ${_this.balance}, currency: ${_this.currency}, pendingWithdrawals: ${_this.pendingWithdrawals}, debtLimit: ${_this.debtLimit}, isLocked: ${_this.isLocked}, minWithdrawalAmount: ${_this.minWithdrawalAmount})';
}
}

abstract mixin class $WalletSummaryCopyWith<$Res>  {
  factory $WalletSummaryCopyWith(WalletSummary value, $Res Function(WalletSummary) _then) = _$WalletSummaryCopyWithImpl;
@useResult
$Res call({
@NumFromJson() double balance, String currency,@NumFromJson() double pendingWithdrawals,@NumFromJson() double debtLimit,@BoolFromJson() bool isLocked,@NullableNumFromJson() double? minWithdrawalAmount
});
}
class _$WalletSummaryCopyWithImpl<$Res>
    implements $WalletSummaryCopyWith<$Res> {
  _$WalletSummaryCopyWithImpl(this._self, this._then);

  final WalletSummary _self;
  final $Res Function(WalletSummary) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? balance = null,Object? currency = null,Object? pendingWithdrawals = null,Object? debtLimit = null,Object? isLocked = null,Object? minWithdrawalAmount = freezed,}) {
  return _then(WalletSummary(
balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,pendingWithdrawals: null == pendingWithdrawals ? _self.pendingWithdrawals : pendingWithdrawals // ignore: cast_nullable_to_non_nullable
as double,debtLimit: null == debtLimit ? _self.debtLimit : debtLimit // ignore: cast_nullable_to_non_nullable
as double,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,minWithdrawalAmount: freezed == minWithdrawalAmount ? _self.minWithdrawalAmount : minWithdrawalAmount // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
}

extension WalletSummaryPatterns on WalletSummary {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletSummary() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletSummary value)  $default,){
final _that = this;
switch (_that) {
case _WalletSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WalletSummary() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@NumFromJson()  double balance,  String currency, @NumFromJson()  double pendingWithdrawals, @NumFromJson()  double debtLimit, @BoolFromJson()  bool isLocked, @NullableNumFromJson()  double? minWithdrawalAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletSummary() when $default != null:
return $default(_that.balance,_that.currency,_that.pendingWithdrawals,_that.debtLimit,_that.isLocked,_that.minWithdrawalAmount);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@NumFromJson()  double balance,  String currency, @NumFromJson()  double pendingWithdrawals, @NumFromJson()  double debtLimit, @BoolFromJson()  bool isLocked, @NullableNumFromJson()  double? minWithdrawalAmount)  $default,) {final _that = this;
switch (_that) {
case _WalletSummary():
return $default(_that.balance,_that.currency,_that.pendingWithdrawals,_that.debtLimit,_that.isLocked,_that.minWithdrawalAmount);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@NumFromJson()  double balance,  String currency, @NumFromJson()  double pendingWithdrawals, @NumFromJson()  double debtLimit, @BoolFromJson()  bool isLocked, @NullableNumFromJson()  double? minWithdrawalAmount)?  $default,) {final _that = this;
switch (_that) {
case _WalletSummary() when $default != null:
return $default(_that.balance,_that.currency,_that.pendingWithdrawals,_that.debtLimit,_that.isLocked,_that.minWithdrawalAmount);case _:
  return null;
}
}
}

@JsonSerializable()

class _WalletSummary extends WalletSummary {
  const _WalletSummary({@NumFromJson() this.balance = 0, this.currency = 'IQD', @NumFromJson() this.pendingWithdrawals = 0, @NumFromJson() this.debtLimit = 0, @BoolFromJson() this.isLocked = false, @NullableNumFromJson() this.minWithdrawalAmount}): super._();
  factory _WalletSummary.fromJson(Map<String, dynamic> json) => _$WalletSummaryFromJson(json);

@override@JsonKey()@NumFromJson() final  double balance;
@override@JsonKey() final  String currency;
@override@JsonKey()@NumFromJson() final  double pendingWithdrawals;
@override@JsonKey()@NumFromJson() final  double debtLimit;
@override@JsonKey()@BoolFromJson() final  bool isLocked;
@override@NullableNumFromJson() final  double? minWithdrawalAmount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletSummaryCopyWith<_WalletSummary> get copyWith => __$WalletSummaryCopyWithImpl<_WalletSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalletSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletSummary&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.pendingWithdrawals, pendingWithdrawals) || other.pendingWithdrawals == pendingWithdrawals)&&(identical(other.debtLimit, debtLimit) || other.debtLimit == debtLimit)&&(identical(other.isLocked, isLocked) || other.isLocked == isLocked)&&(identical(other.minWithdrawalAmount, minWithdrawalAmount) || other.minWithdrawalAmount == minWithdrawalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,balance,currency,pendingWithdrawals,debtLimit,isLocked,minWithdrawalAmount);
}

@override
String toString() {
    return 'WalletSummary(balance: $balance, currency: $currency, pendingWithdrawals: $pendingWithdrawals, debtLimit: $debtLimit, isLocked: $isLocked, minWithdrawalAmount: $minWithdrawalAmount)';
}
}

abstract mixin class _$WalletSummaryCopyWith<$Res> implements $WalletSummaryCopyWith<$Res> {
  factory _$WalletSummaryCopyWith(_WalletSummary value, $Res Function(_WalletSummary) _then) = __$WalletSummaryCopyWithImpl;
@override @useResult
$Res call({
@NumFromJson() double balance, String currency,@NumFromJson() double pendingWithdrawals,@NumFromJson() double debtLimit,@BoolFromJson() bool isLocked,@NullableNumFromJson() double? minWithdrawalAmount
});
}
class __$WalletSummaryCopyWithImpl<$Res>
    implements _$WalletSummaryCopyWith<$Res> {
  __$WalletSummaryCopyWithImpl(this._self, this._then);

  final _WalletSummary _self;
  final $Res Function(_WalletSummary) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? balance = null,Object? currency = null,Object? pendingWithdrawals = null,Object? debtLimit = null,Object? isLocked = null,Object? minWithdrawalAmount = freezed,}) {
  return _then(_WalletSummary(
balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,pendingWithdrawals: null == pendingWithdrawals ? _self.pendingWithdrawals : pendingWithdrawals // ignore: cast_nullable_to_non_nullable
as double,debtLimit: null == debtLimit ? _self.debtLimit : debtLimit // ignore: cast_nullable_to_non_nullable
as double,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,minWithdrawalAmount: freezed == minWithdrawalAmount ? _self.minWithdrawalAmount : minWithdrawalAmount // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
}

mixin _$LedgerEntry {
@IntFromJson() int get id; String? get userType;@NullableIntFromJson() int? get userId;@JsonKey(unknownEnumValue: LedgerDirection.unknown) LedgerDirection get direction;@IntFromJson() int get amount;@NullableNumFromJson() double? get balanceBefore;@NumFromJson() double get balanceAfter;@JsonKey(unknownEnumValue: LedgerReason.unknown) LedgerReason get reason; String? get referenceType;@NullableIntFromJson() int? get referenceId;@JsonKey(unknownEnumValue: LedgerStatus.unknown) LedgerStatus get status; String? get description;@DateTimeIsoConverter() DateTime get createdAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerEntryCopyWith<LedgerEntry> get copyWith => _$LedgerEntryCopyWithImpl<LedgerEntry>(this as LedgerEntry, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as LedgerEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userType, _this.userType) || other.userType == _this.userType)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.direction, _this.direction) || other.direction == _this.direction)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.balanceBefore, _this.balanceBefore) || other.balanceBefore == _this.balanceBefore)&&(identical(other.balanceAfter, _this.balanceAfter) || other.balanceAfter == _this.balanceAfter)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.referenceType, _this.referenceType) || other.referenceType == _this.referenceType)&&(identical(other.referenceId, _this.referenceId) || other.referenceId == _this.referenceId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LedgerEntry;
  return Object.hash(runtimeType,_this.id,_this.userType,_this.userId,_this.direction,_this.amount,_this.balanceBefore,_this.balanceAfter,_this.reason,_this.referenceType,_this.referenceId,_this.status,_this.description,_this.createdAt);
}

@override
String toString() {
  final _this = this as LedgerEntry;
  return 'LedgerEntry(id: ${_this.id}, userType: ${_this.userType}, userId: ${_this.userId}, direction: ${_this.direction}, amount: ${_this.amount}, balanceBefore: ${_this.balanceBefore}, balanceAfter: ${_this.balanceAfter}, reason: ${_this.reason}, referenceType: ${_this.referenceType}, referenceId: ${_this.referenceId}, status: ${_this.status}, description: ${_this.description}, createdAt: ${_this.createdAt})';
}
}

abstract mixin class $LedgerEntryCopyWith<$Res>  {
  factory $LedgerEntryCopyWith(LedgerEntry value, $Res Function(LedgerEntry) _then) = _$LedgerEntryCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String? userType,@NullableIntFromJson() int? userId,@JsonKey(unknownEnumValue: LedgerDirection.unknown) LedgerDirection direction,@IntFromJson() int amount,@NullableNumFromJson() double? balanceBefore,@NumFromJson() double balanceAfter,@JsonKey(unknownEnumValue: LedgerReason.unknown) LedgerReason reason, String? referenceType,@NullableIntFromJson() int? referenceId,@JsonKey(unknownEnumValue: LedgerStatus.unknown) LedgerStatus status, String? description,@DateTimeIsoConverter() DateTime createdAt
});
}
class _$LedgerEntryCopyWithImpl<$Res>
    implements $LedgerEntryCopyWith<$Res> {
  _$LedgerEntryCopyWithImpl(this._self, this._then);

  final LedgerEntry _self;
  final $Res Function(LedgerEntry) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userType = freezed,Object? userId = freezed,Object? direction = null,Object? amount = null,Object? balanceBefore = freezed,Object? balanceAfter = null,Object? reason = null,Object? referenceType = freezed,Object? referenceId = freezed,Object? status = null,Object? description = freezed,Object? createdAt = null,}) {
  return _then(LedgerEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as LedgerDirection,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,balanceBefore: freezed == balanceBefore ? _self.balanceBefore : balanceBefore // ignore: cast_nullable_to_non_nullable
as double?,balanceAfter: null == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as double,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as LedgerReason,referenceType: freezed == referenceType ? _self.referenceType : referenceType // ignore: cast_nullable_to_non_nullable
as String?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LedgerStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
}

extension LedgerEntryPatterns on LedgerEntry {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerEntry() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerEntry value)  $default,){
final _that = this;
switch (_that) {
case _LedgerEntry():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerEntry() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String? userType, @NullableIntFromJson()  int? userId, @JsonKey(unknownEnumValue: LedgerDirection.unknown)  LedgerDirection direction, @IntFromJson()  int amount, @NullableNumFromJson()  double? balanceBefore, @NumFromJson()  double balanceAfter, @JsonKey(unknownEnumValue: LedgerReason.unknown)  LedgerReason reason,  String? referenceType, @NullableIntFromJson()  int? referenceId, @JsonKey(unknownEnumValue: LedgerStatus.unknown)  LedgerStatus status,  String? description, @DateTimeIsoConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerEntry() when $default != null:
return $default(_that.id,_that.userType,_that.userId,_that.direction,_that.amount,_that.balanceBefore,_that.balanceAfter,_that.reason,_that.referenceType,_that.referenceId,_that.status,_that.description,_that.createdAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String? userType, @NullableIntFromJson()  int? userId, @JsonKey(unknownEnumValue: LedgerDirection.unknown)  LedgerDirection direction, @IntFromJson()  int amount, @NullableNumFromJson()  double? balanceBefore, @NumFromJson()  double balanceAfter, @JsonKey(unknownEnumValue: LedgerReason.unknown)  LedgerReason reason,  String? referenceType, @NullableIntFromJson()  int? referenceId, @JsonKey(unknownEnumValue: LedgerStatus.unknown)  LedgerStatus status,  String? description, @DateTimeIsoConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _LedgerEntry():
return $default(_that.id,_that.userType,_that.userId,_that.direction,_that.amount,_that.balanceBefore,_that.balanceAfter,_that.reason,_that.referenceType,_that.referenceId,_that.status,_that.description,_that.createdAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String? userType, @NullableIntFromJson()  int? userId, @JsonKey(unknownEnumValue: LedgerDirection.unknown)  LedgerDirection direction, @IntFromJson()  int amount, @NullableNumFromJson()  double? balanceBefore, @NumFromJson()  double balanceAfter, @JsonKey(unknownEnumValue: LedgerReason.unknown)  LedgerReason reason,  String? referenceType, @NullableIntFromJson()  int? referenceId, @JsonKey(unknownEnumValue: LedgerStatus.unknown)  LedgerStatus status,  String? description, @DateTimeIsoConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _LedgerEntry() when $default != null:
return $default(_that.id,_that.userType,_that.userId,_that.direction,_that.amount,_that.balanceBefore,_that.balanceAfter,_that.reason,_that.referenceType,_that.referenceId,_that.status,_that.description,_that.createdAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _LedgerEntry extends LedgerEntry {
  const _LedgerEntry({@IntFromJson() required this.id, this.userType, @NullableIntFromJson() this.userId, @JsonKey(unknownEnumValue: LedgerDirection.unknown) required this.direction, @IntFromJson() required this.amount, @NullableNumFromJson() this.balanceBefore, @NumFromJson() this.balanceAfter = 0, @JsonKey(unknownEnumValue: LedgerReason.unknown) required this.reason, this.referenceType, @NullableIntFromJson() this.referenceId, @JsonKey(unknownEnumValue: LedgerStatus.unknown) this.status = LedgerStatus.completed, this.description, @DateTimeIsoConverter() required this.createdAt}): super._();
  factory _LedgerEntry.fromJson(Map<String, dynamic> json) => _$LedgerEntryFromJson(json);

@override@IntFromJson() final  int id;
@override final  String? userType;
@override@NullableIntFromJson() final  int? userId;
@override@JsonKey(unknownEnumValue: LedgerDirection.unknown) final  LedgerDirection direction;
@override@IntFromJson() final  int amount;
@override@NullableNumFromJson() final  double? balanceBefore;
@override@JsonKey()@NumFromJson() final  double balanceAfter;
@override@JsonKey(unknownEnumValue: LedgerReason.unknown) final  LedgerReason reason;
@override final  String? referenceType;
@override@NullableIntFromJson() final  int? referenceId;
@override@JsonKey(unknownEnumValue: LedgerStatus.unknown) final  LedgerStatus status;
@override final  String? description;
@override@DateTimeIsoConverter() final  DateTime createdAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerEntryCopyWith<_LedgerEntry> get copyWith => __$LedgerEntryCopyWithImpl<_LedgerEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LedgerEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.balanceBefore, balanceBefore) || other.balanceBefore == balanceBefore)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.referenceType, referenceType) || other.referenceType == referenceType)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userType,userId,direction,amount,balanceBefore,balanceAfter,reason,referenceType,referenceId,status,description,createdAt);
}

@override
String toString() {
    return 'LedgerEntry(id: $id, userType: $userType, userId: $userId, direction: $direction, amount: $amount, balanceBefore: $balanceBefore, balanceAfter: $balanceAfter, reason: $reason, referenceType: $referenceType, referenceId: $referenceId, status: $status, description: $description, createdAt: $createdAt)';
}
}

abstract mixin class _$LedgerEntryCopyWith<$Res> implements $LedgerEntryCopyWith<$Res> {
  factory _$LedgerEntryCopyWith(_LedgerEntry value, $Res Function(_LedgerEntry) _then) = __$LedgerEntryCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String? userType,@NullableIntFromJson() int? userId,@JsonKey(unknownEnumValue: LedgerDirection.unknown) LedgerDirection direction,@IntFromJson() int amount,@NullableNumFromJson() double? balanceBefore,@NumFromJson() double balanceAfter,@JsonKey(unknownEnumValue: LedgerReason.unknown) LedgerReason reason, String? referenceType,@NullableIntFromJson() int? referenceId,@JsonKey(unknownEnumValue: LedgerStatus.unknown) LedgerStatus status, String? description,@DateTimeIsoConverter() DateTime createdAt
});
}
class __$LedgerEntryCopyWithImpl<$Res>
    implements _$LedgerEntryCopyWith<$Res> {
  __$LedgerEntryCopyWithImpl(this._self, this._then);

  final _LedgerEntry _self;
  final $Res Function(_LedgerEntry) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userType = freezed,Object? userId = freezed,Object? direction = null,Object? amount = null,Object? balanceBefore = freezed,Object? balanceAfter = null,Object? reason = null,Object? referenceType = freezed,Object? referenceId = freezed,Object? status = null,Object? description = freezed,Object? createdAt = null,}) {
  return _then(_LedgerEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as LedgerDirection,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,balanceBefore: freezed == balanceBefore ? _self.balanceBefore : balanceBefore // ignore: cast_nullable_to_non_nullable
as double?,balanceAfter: null == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as double,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as LedgerReason,referenceType: freezed == referenceType ? _self.referenceType : referenceType // ignore: cast_nullable_to_non_nullable
as String?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LedgerStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
}

mixin _$BankAccount {
@IntFromJson() int get id; String get bankName; String get accountNumber; String get accountName;@BoolFromJson() bool get isActive;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankAccountCopyWith<BankAccount> get copyWith => _$BankAccountCopyWithImpl<BankAccount>(this as BankAccount, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as BankAccount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankAccount&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.bankName, _this.bankName) || other.bankName == _this.bankName)&&(identical(other.accountNumber, _this.accountNumber) || other.accountNumber == _this.accountNumber)&&(identical(other.accountName, _this.accountName) || other.accountName == _this.accountName)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BankAccount;
  return Object.hash(runtimeType,_this.id,_this.bankName,_this.accountNumber,_this.accountName,_this.isActive);
}

@override
String toString() {
  final _this = this as BankAccount;
  return 'BankAccount(id: ${_this.id}, bankName: ${_this.bankName}, accountNumber: ${_this.accountNumber}, accountName: ${_this.accountName}, isActive: ${_this.isActive})';
}
}

abstract mixin class $BankAccountCopyWith<$Res>  {
  factory $BankAccountCopyWith(BankAccount value, $Res Function(BankAccount) _then) = _$BankAccountCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String bankName, String accountNumber, String accountName,@BoolFromJson() bool isActive
});
}
class _$BankAccountCopyWithImpl<$Res>
    implements $BankAccountCopyWith<$Res> {
  _$BankAccountCopyWithImpl(this._self, this._then);

  final BankAccount _self;
  final $Res Function(BankAccount) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bankName = null,Object? accountNumber = null,Object? accountName = null,Object? isActive = null,}) {
  return _then(BankAccount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

extension BankAccountPatterns on BankAccount {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankAccount() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankAccount value)  $default,){
final _that = this;
switch (_that) {
case _BankAccount():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankAccount value)?  $default,){
final _that = this;
switch (_that) {
case _BankAccount() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String bankName,  String accountNumber,  String accountName, @BoolFromJson()  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankAccount() when $default != null:
return $default(_that.id,_that.bankName,_that.accountNumber,_that.accountName,_that.isActive);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String bankName,  String accountNumber,  String accountName, @BoolFromJson()  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _BankAccount():
return $default(_that.id,_that.bankName,_that.accountNumber,_that.accountName,_that.isActive);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String bankName,  String accountNumber,  String accountName, @BoolFromJson()  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _BankAccount() when $default != null:
return $default(_that.id,_that.bankName,_that.accountNumber,_that.accountName,_that.isActive);case _:
  return null;
}
}
}

@JsonSerializable()

class _BankAccount implements BankAccount {
  const _BankAccount({@IntFromJson() required this.id, required this.bankName, required this.accountNumber, required this.accountName, @BoolFromJson() this.isActive = true});
  factory _BankAccount.fromJson(Map<String, dynamic> json) => _$BankAccountFromJson(json);

@override@IntFromJson() final  int id;
@override final  String bankName;
@override final  String accountNumber;
@override final  String accountName;
@override@JsonKey()@BoolFromJson() final  bool isActive;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankAccountCopyWith<_BankAccount> get copyWith => __$BankAccountCopyWithImpl<_BankAccount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankAccountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankAccount&&(identical(other.id, id) || other.id == id)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,bankName,accountNumber,accountName,isActive);
}

@override
String toString() {
    return 'BankAccount(id: $id, bankName: $bankName, accountNumber: $accountNumber, accountName: $accountName, isActive: $isActive)';
}
}

abstract mixin class _$BankAccountCopyWith<$Res> implements $BankAccountCopyWith<$Res> {
  factory _$BankAccountCopyWith(_BankAccount value, $Res Function(_BankAccount) _then) = __$BankAccountCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String bankName, String accountNumber, String accountName,@BoolFromJson() bool isActive
});
}
class __$BankAccountCopyWithImpl<$Res>
    implements _$BankAccountCopyWith<$Res> {
  __$BankAccountCopyWithImpl(this._self, this._then);

  final _BankAccount _self;
  final $Res Function(_BankAccount) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bankName = null,Object? accountNumber = null,Object? accountName = null,Object? isActive = null,}) {
  return _then(_BankAccount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

mixin _$RechargeRequest {
@IntFromJson() int get id;@IntFromJson() int get amount; String? get bankName;@JsonKey(unknownEnumValue: RequestStatus.unknown) RequestStatus get status; String? get adminNotes; String? get receiptUrl;@DateTimeIsoConverter() DateTime get createdAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RechargeRequestCopyWith<RechargeRequest> get copyWith => _$RechargeRequestCopyWithImpl<RechargeRequest>(this as RechargeRequest, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as RechargeRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RechargeRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.bankName, _this.bankName) || other.bankName == _this.bankName)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.adminNotes, _this.adminNotes) || other.adminNotes == _this.adminNotes)&&(identical(other.receiptUrl, _this.receiptUrl) || other.receiptUrl == _this.receiptUrl)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RechargeRequest;
  return Object.hash(runtimeType,_this.id,_this.amount,_this.bankName,_this.status,_this.adminNotes,_this.receiptUrl,_this.createdAt);
}

@override
String toString() {
  final _this = this as RechargeRequest;
  return 'RechargeRequest(id: ${_this.id}, amount: ${_this.amount}, bankName: ${_this.bankName}, status: ${_this.status}, adminNotes: ${_this.adminNotes}, receiptUrl: ${_this.receiptUrl}, createdAt: ${_this.createdAt})';
}
}

abstract mixin class $RechargeRequestCopyWith<$Res>  {
  factory $RechargeRequestCopyWith(RechargeRequest value, $Res Function(RechargeRequest) _then) = _$RechargeRequestCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id,@IntFromJson() int amount, String? bankName,@JsonKey(unknownEnumValue: RequestStatus.unknown) RequestStatus status, String? adminNotes, String? receiptUrl,@DateTimeIsoConverter() DateTime createdAt
});
}
class _$RechargeRequestCopyWithImpl<$Res>
    implements $RechargeRequestCopyWith<$Res> {
  _$RechargeRequestCopyWithImpl(this._self, this._then);

  final RechargeRequest _self;
  final $Res Function(RechargeRequest) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amount = null,Object? bankName = freezed,Object? status = null,Object? adminNotes = freezed,Object? receiptUrl = freezed,Object? createdAt = null,}) {
  return _then(RechargeRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,adminNotes: freezed == adminNotes ? _self.adminNotes : adminNotes // ignore: cast_nullable_to_non_nullable
as String?,receiptUrl: freezed == receiptUrl ? _self.receiptUrl : receiptUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
}

extension RechargeRequestPatterns on RechargeRequest {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RechargeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RechargeRequest() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RechargeRequest value)  $default,){
final _that = this;
switch (_that) {
case _RechargeRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RechargeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RechargeRequest() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @IntFromJson()  int amount,  String? bankName, @JsonKey(unknownEnumValue: RequestStatus.unknown)  RequestStatus status,  String? adminNotes,  String? receiptUrl, @DateTimeIsoConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RechargeRequest() when $default != null:
return $default(_that.id,_that.amount,_that.bankName,_that.status,_that.adminNotes,_that.receiptUrl,_that.createdAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @IntFromJson()  int amount,  String? bankName, @JsonKey(unknownEnumValue: RequestStatus.unknown)  RequestStatus status,  String? adminNotes,  String? receiptUrl, @DateTimeIsoConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _RechargeRequest():
return $default(_that.id,_that.amount,_that.bankName,_that.status,_that.adminNotes,_that.receiptUrl,_that.createdAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id, @IntFromJson()  int amount,  String? bankName, @JsonKey(unknownEnumValue: RequestStatus.unknown)  RequestStatus status,  String? adminNotes,  String? receiptUrl, @DateTimeIsoConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RechargeRequest() when $default != null:
return $default(_that.id,_that.amount,_that.bankName,_that.status,_that.adminNotes,_that.receiptUrl,_that.createdAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _RechargeRequest implements RechargeRequest {
  const _RechargeRequest({@IntFromJson() required this.id, @IntFromJson() required this.amount, this.bankName, @JsonKey(unknownEnumValue: RequestStatus.unknown) this.status = RequestStatus.pending, this.adminNotes, this.receiptUrl, @DateTimeIsoConverter() required this.createdAt});
  factory _RechargeRequest.fromJson(Map<String, dynamic> json) => _$RechargeRequestFromJson(json);

@override@IntFromJson() final  int id;
@override@IntFromJson() final  int amount;
@override final  String? bankName;
@override@JsonKey(unknownEnumValue: RequestStatus.unknown) final  RequestStatus status;
@override final  String? adminNotes;
@override final  String? receiptUrl;
@override@DateTimeIsoConverter() final  DateTime createdAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RechargeRequestCopyWith<_RechargeRequest> get copyWith => __$RechargeRequestCopyWithImpl<_RechargeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RechargeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RechargeRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.status, status) || other.status == status)&&(identical(other.adminNotes, adminNotes) || other.adminNotes == adminNotes)&&(identical(other.receiptUrl, receiptUrl) || other.receiptUrl == receiptUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,amount,bankName,status,adminNotes,receiptUrl,createdAt);
}

@override
String toString() {
    return 'RechargeRequest(id: $id, amount: $amount, bankName: $bankName, status: $status, adminNotes: $adminNotes, receiptUrl: $receiptUrl, createdAt: $createdAt)';
}
}

abstract mixin class _$RechargeRequestCopyWith<$Res> implements $RechargeRequestCopyWith<$Res> {
  factory _$RechargeRequestCopyWith(_RechargeRequest value, $Res Function(_RechargeRequest) _then) = __$RechargeRequestCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id,@IntFromJson() int amount, String? bankName,@JsonKey(unknownEnumValue: RequestStatus.unknown) RequestStatus status, String? adminNotes, String? receiptUrl,@DateTimeIsoConverter() DateTime createdAt
});
}
class __$RechargeRequestCopyWithImpl<$Res>
    implements _$RechargeRequestCopyWith<$Res> {
  __$RechargeRequestCopyWithImpl(this._self, this._then);

  final _RechargeRequest _self;
  final $Res Function(_RechargeRequest) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amount = null,Object? bankName = freezed,Object? status = null,Object? adminNotes = freezed,Object? receiptUrl = freezed,Object? createdAt = null,}) {
  return _then(_RechargeRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,adminNotes: freezed == adminNotes ? _self.adminNotes : adminNotes // ignore: cast_nullable_to_non_nullable
as String?,receiptUrl: freezed == receiptUrl ? _self.receiptUrl : receiptUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
}

mixin _$WithdrawalRequest {
@IntFromJson() int get id;@IntFromJson() int get amount; String get bankName; String get accountNumber; String get accountHolder;@JsonKey(unknownEnumValue: RequestStatus.unknown) RequestStatus get status; String? get adminNotes;@DateTimeIsoConverter() DateTime get createdAt;@NullableDateTimeIsoConverter() DateTime? get processedAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WithdrawalRequestCopyWith<WithdrawalRequest> get copyWith => _$WithdrawalRequestCopyWithImpl<WithdrawalRequest>(this as WithdrawalRequest, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as WithdrawalRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WithdrawalRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.bankName, _this.bankName) || other.bankName == _this.bankName)&&(identical(other.accountNumber, _this.accountNumber) || other.accountNumber == _this.accountNumber)&&(identical(other.accountHolder, _this.accountHolder) || other.accountHolder == _this.accountHolder)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.adminNotes, _this.adminNotes) || other.adminNotes == _this.adminNotes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.processedAt, _this.processedAt) || other.processedAt == _this.processedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WithdrawalRequest;
  return Object.hash(runtimeType,_this.id,_this.amount,_this.bankName,_this.accountNumber,_this.accountHolder,_this.status,_this.adminNotes,_this.createdAt,_this.processedAt);
}

@override
String toString() {
  final _this = this as WithdrawalRequest;
  return 'WithdrawalRequest(id: ${_this.id}, amount: ${_this.amount}, bankName: ${_this.bankName}, accountNumber: ${_this.accountNumber}, accountHolder: ${_this.accountHolder}, status: ${_this.status}, adminNotes: ${_this.adminNotes}, createdAt: ${_this.createdAt}, processedAt: ${_this.processedAt})';
}
}

abstract mixin class $WithdrawalRequestCopyWith<$Res>  {
  factory $WithdrawalRequestCopyWith(WithdrawalRequest value, $Res Function(WithdrawalRequest) _then) = _$WithdrawalRequestCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id,@IntFromJson() int amount, String bankName, String accountNumber, String accountHolder,@JsonKey(unknownEnumValue: RequestStatus.unknown) RequestStatus status, String? adminNotes,@DateTimeIsoConverter() DateTime createdAt,@NullableDateTimeIsoConverter() DateTime? processedAt
});
}
class _$WithdrawalRequestCopyWithImpl<$Res>
    implements $WithdrawalRequestCopyWith<$Res> {
  _$WithdrawalRequestCopyWithImpl(this._self, this._then);

  final WithdrawalRequest _self;
  final $Res Function(WithdrawalRequest) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amount = null,Object? bankName = null,Object? accountNumber = null,Object? accountHolder = null,Object? status = null,Object? adminNotes = freezed,Object? createdAt = null,Object? processedAt = freezed,}) {
  return _then(WithdrawalRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,accountHolder: null == accountHolder ? _self.accountHolder : accountHolder // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,adminNotes: freezed == adminNotes ? _self.adminNotes : adminNotes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,processedAt: freezed == processedAt ? _self.processedAt : processedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
}

extension WithdrawalRequestPatterns on WithdrawalRequest {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WithdrawalRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WithdrawalRequest() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WithdrawalRequest value)  $default,){
final _that = this;
switch (_that) {
case _WithdrawalRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WithdrawalRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WithdrawalRequest() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @IntFromJson()  int amount,  String bankName,  String accountNumber,  String accountHolder, @JsonKey(unknownEnumValue: RequestStatus.unknown)  RequestStatus status,  String? adminNotes, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? processedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WithdrawalRequest() when $default != null:
return $default(_that.id,_that.amount,_that.bankName,_that.accountNumber,_that.accountHolder,_that.status,_that.adminNotes,_that.createdAt,_that.processedAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @IntFromJson()  int amount,  String bankName,  String accountNumber,  String accountHolder, @JsonKey(unknownEnumValue: RequestStatus.unknown)  RequestStatus status,  String? adminNotes, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? processedAt)  $default,) {final _that = this;
switch (_that) {
case _WithdrawalRequest():
return $default(_that.id,_that.amount,_that.bankName,_that.accountNumber,_that.accountHolder,_that.status,_that.adminNotes,_that.createdAt,_that.processedAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id, @IntFromJson()  int amount,  String bankName,  String accountNumber,  String accountHolder, @JsonKey(unknownEnumValue: RequestStatus.unknown)  RequestStatus status,  String? adminNotes, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? processedAt)?  $default,) {final _that = this;
switch (_that) {
case _WithdrawalRequest() when $default != null:
return $default(_that.id,_that.amount,_that.bankName,_that.accountNumber,_that.accountHolder,_that.status,_that.adminNotes,_that.createdAt,_that.processedAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _WithdrawalRequest implements WithdrawalRequest {
  const _WithdrawalRequest({@IntFromJson() required this.id, @IntFromJson() required this.amount, required this.bankName, required this.accountNumber, required this.accountHolder, @JsonKey(unknownEnumValue: RequestStatus.unknown) this.status = RequestStatus.pending, this.adminNotes, @DateTimeIsoConverter() required this.createdAt, @NullableDateTimeIsoConverter() this.processedAt});
  factory _WithdrawalRequest.fromJson(Map<String, dynamic> json) => _$WithdrawalRequestFromJson(json);

@override@IntFromJson() final  int id;
@override@IntFromJson() final  int amount;
@override final  String bankName;
@override final  String accountNumber;
@override final  String accountHolder;
@override@JsonKey(unknownEnumValue: RequestStatus.unknown) final  RequestStatus status;
@override final  String? adminNotes;
@override@DateTimeIsoConverter() final  DateTime createdAt;
@override@NullableDateTimeIsoConverter() final  DateTime? processedAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WithdrawalRequestCopyWith<_WithdrawalRequest> get copyWith => __$WithdrawalRequestCopyWithImpl<_WithdrawalRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WithdrawalRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WithdrawalRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.accountHolder, accountHolder) || other.accountHolder == accountHolder)&&(identical(other.status, status) || other.status == status)&&(identical(other.adminNotes, adminNotes) || other.adminNotes == adminNotes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.processedAt, processedAt) || other.processedAt == processedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,amount,bankName,accountNumber,accountHolder,status,adminNotes,createdAt,processedAt);
}

@override
String toString() {
    return 'WithdrawalRequest(id: $id, amount: $amount, bankName: $bankName, accountNumber: $accountNumber, accountHolder: $accountHolder, status: $status, adminNotes: $adminNotes, createdAt: $createdAt, processedAt: $processedAt)';
}
}

abstract mixin class _$WithdrawalRequestCopyWith<$Res> implements $WithdrawalRequestCopyWith<$Res> {
  factory _$WithdrawalRequestCopyWith(_WithdrawalRequest value, $Res Function(_WithdrawalRequest) _then) = __$WithdrawalRequestCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id,@IntFromJson() int amount, String bankName, String accountNumber, String accountHolder,@JsonKey(unknownEnumValue: RequestStatus.unknown) RequestStatus status, String? adminNotes,@DateTimeIsoConverter() DateTime createdAt,@NullableDateTimeIsoConverter() DateTime? processedAt
});
}
class __$WithdrawalRequestCopyWithImpl<$Res>
    implements _$WithdrawalRequestCopyWith<$Res> {
  __$WithdrawalRequestCopyWithImpl(this._self, this._then);

  final _WithdrawalRequest _self;
  final $Res Function(_WithdrawalRequest) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amount = null,Object? bankName = null,Object? accountNumber = null,Object? accountHolder = null,Object? status = null,Object? adminNotes = freezed,Object? createdAt = null,Object? processedAt = freezed,}) {
  return _then(_WithdrawalRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,accountHolder: null == accountHolder ? _self.accountHolder : accountHolder // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,adminNotes: freezed == adminNotes ? _self.adminNotes : adminNotes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,processedAt: freezed == processedAt ? _self.processedAt : processedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
}

mixin _$RechargeResult {
@IntFromJson() int get amount;@NumFromJson() double get balance;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RechargeResultCopyWith<RechargeResult> get copyWith => _$RechargeResultCopyWithImpl<RechargeResult>(this as RechargeResult, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as RechargeResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RechargeResult&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.balance, _this.balance) || other.balance == _this.balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RechargeResult;
  return Object.hash(runtimeType,_this.amount,_this.balance);
}

@override
String toString() {
  final _this = this as RechargeResult;
  return 'RechargeResult(amount: ${_this.amount}, balance: ${_this.balance})';
}
}

abstract mixin class $RechargeResultCopyWith<$Res>  {
  factory $RechargeResultCopyWith(RechargeResult value, $Res Function(RechargeResult) _then) = _$RechargeResultCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int amount,@NumFromJson() double balance
});
}
class _$RechargeResultCopyWithImpl<$Res>
    implements $RechargeResultCopyWith<$Res> {
  _$RechargeResultCopyWithImpl(this._self, this._then);

  final RechargeResult _self;
  final $Res Function(RechargeResult) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? balance = null,}) {
  return _then(RechargeResult(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
}

extension RechargeResultPatterns on RechargeResult {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RechargeResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RechargeResult() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RechargeResult value)  $default,){
final _that = this;
switch (_that) {
case _RechargeResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RechargeResult value)?  $default,){
final _that = this;
switch (_that) {
case _RechargeResult() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int amount, @NumFromJson()  double balance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RechargeResult() when $default != null:
return $default(_that.amount,_that.balance);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int amount, @NumFromJson()  double balance)  $default,) {final _that = this;
switch (_that) {
case _RechargeResult():
return $default(_that.amount,_that.balance);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int amount, @NumFromJson()  double balance)?  $default,) {final _that = this;
switch (_that) {
case _RechargeResult() when $default != null:
return $default(_that.amount,_that.balance);case _:
  return null;
}
}
}

@JsonSerializable()

class _RechargeResult implements RechargeResult {
  const _RechargeResult({@IntFromJson() required this.amount, @NumFromJson() required this.balance});
  factory _RechargeResult.fromJson(Map<String, dynamic> json) => _$RechargeResultFromJson(json);

@override@IntFromJson() final  int amount;
@override@NumFromJson() final  double balance;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RechargeResultCopyWith<_RechargeResult> get copyWith => __$RechargeResultCopyWithImpl<_RechargeResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RechargeResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RechargeResult&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.balance, balance) || other.balance == balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,balance);
}

@override
String toString() {
    return 'RechargeResult(amount: $amount, balance: $balance)';
}
}

abstract mixin class _$RechargeResultCopyWith<$Res> implements $RechargeResultCopyWith<$Res> {
  factory _$RechargeResultCopyWith(_RechargeResult value, $Res Function(_RechargeResult) _then) = __$RechargeResultCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int amount,@NumFromJson() double balance
});
}
class __$RechargeResultCopyWithImpl<$Res>
    implements _$RechargeResultCopyWith<$Res> {
  __$RechargeResultCopyWithImpl(this._self, this._then);

  final _RechargeResult _self;
  final $Res Function(_RechargeResult) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? balance = null,}) {
  return _then(_RechargeResult(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
}

// dart format on
