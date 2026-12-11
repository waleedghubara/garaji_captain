// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'captain_models.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$CaptainPresence {
@IntFromJson() int get captainId;@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode get mode;@NullableIntFromJson() int? get vehicleId;@NullableIntFromJson() int? get seatsFromGovernorateId;@NullableIntFromJson() int? get seatsToGovernorateId;
@NullableIntFromJson() int? get seatsOffered;
@NullableBoolFromJson() bool? get frontSeatOffered;@NullableNumFromJson() double? get lat;@NullableNumFromJson() double? get lng;@NullableNumFromJson() double? get heading;@NullableDateTimeIsoConverter() DateTime? get locationUpdatedAt;@NullableDateTimeIsoConverter() DateTime? get modeChangedAt;@NullableIntFromJson() int? get currentTripId;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptainPresenceCopyWith<CaptainPresence> get copyWith => _$CaptainPresenceCopyWithImpl<CaptainPresence>(this as CaptainPresence, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as CaptainPresence;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptainPresence&&(identical(other.captainId, _this.captainId) || other.captainId == _this.captainId)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.vehicleId, _this.vehicleId) || other.vehicleId == _this.vehicleId)&&(identical(other.seatsFromGovernorateId, _this.seatsFromGovernorateId) || other.seatsFromGovernorateId == _this.seatsFromGovernorateId)&&(identical(other.seatsToGovernorateId, _this.seatsToGovernorateId) || other.seatsToGovernorateId == _this.seatsToGovernorateId)&&(identical(other.seatsOffered, _this.seatsOffered) || other.seatsOffered == _this.seatsOffered)&&(identical(other.frontSeatOffered, _this.frontSeatOffered) || other.frontSeatOffered == _this.frontSeatOffered)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.heading, _this.heading) || other.heading == _this.heading)&&(identical(other.locationUpdatedAt, _this.locationUpdatedAt) || other.locationUpdatedAt == _this.locationUpdatedAt)&&(identical(other.modeChangedAt, _this.modeChangedAt) || other.modeChangedAt == _this.modeChangedAt)&&(identical(other.currentTripId, _this.currentTripId) || other.currentTripId == _this.currentTripId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CaptainPresence;
  return Object.hash(runtimeType,_this.captainId,_this.mode,_this.vehicleId,_this.seatsFromGovernorateId,_this.seatsToGovernorateId,_this.seatsOffered,_this.frontSeatOffered,_this.lat,_this.lng,_this.heading,_this.locationUpdatedAt,_this.modeChangedAt,_this.currentTripId);
}

@override
String toString() {
  final _this = this as CaptainPresence;
  return 'CaptainPresence(captainId: ${_this.captainId}, mode: ${_this.mode}, vehicleId: ${_this.vehicleId}, seatsFromGovernorateId: ${_this.seatsFromGovernorateId}, seatsToGovernorateId: ${_this.seatsToGovernorateId}, seatsOffered: ${_this.seatsOffered}, frontSeatOffered: ${_this.frontSeatOffered}, lat: ${_this.lat}, lng: ${_this.lng}, heading: ${_this.heading}, locationUpdatedAt: ${_this.locationUpdatedAt}, modeChangedAt: ${_this.modeChangedAt}, currentTripId: ${_this.currentTripId})';
}
}

abstract mixin class $CaptainPresenceCopyWith<$Res>  {
  factory $CaptainPresenceCopyWith(CaptainPresence value, $Res Function(CaptainPresence) _then) = _$CaptainPresenceCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int captainId,@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode mode,@NullableIntFromJson() int? vehicleId,@NullableIntFromJson() int? seatsFromGovernorateId,@NullableIntFromJson() int? seatsToGovernorateId,@NullableIntFromJson() int? seatsOffered,@NullableBoolFromJson() bool? frontSeatOffered,@NullableNumFromJson() double? lat,@NullableNumFromJson() double? lng,@NullableNumFromJson() double? heading,@NullableDateTimeIsoConverter() DateTime? locationUpdatedAt,@NullableDateTimeIsoConverter() DateTime? modeChangedAt,@NullableIntFromJson() int? currentTripId
});
}
class _$CaptainPresenceCopyWithImpl<$Res>
    implements $CaptainPresenceCopyWith<$Res> {
  _$CaptainPresenceCopyWithImpl(this._self, this._then);

  final CaptainPresence _self;
  final $Res Function(CaptainPresence) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? captainId = null,Object? mode = null,Object? vehicleId = freezed,Object? seatsFromGovernorateId = freezed,Object? seatsToGovernorateId = freezed,Object? seatsOffered = freezed,Object? frontSeatOffered = freezed,Object? lat = freezed,Object? lng = freezed,Object? heading = freezed,Object? locationUpdatedAt = freezed,Object? modeChangedAt = freezed,Object? currentTripId = freezed,}) {
  return _then(CaptainPresence(
captainId: null == captainId ? _self.captainId : captainId // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CaptainMode,vehicleId: freezed == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as int?,seatsFromGovernorateId: freezed == seatsFromGovernorateId ? _self.seatsFromGovernorateId : seatsFromGovernorateId // ignore: cast_nullable_to_non_nullable
as int?,seatsToGovernorateId: freezed == seatsToGovernorateId ? _self.seatsToGovernorateId : seatsToGovernorateId // ignore: cast_nullable_to_non_nullable
as int?,seatsOffered: freezed == seatsOffered ? _self.seatsOffered : seatsOffered // ignore: cast_nullable_to_non_nullable
as int?,frontSeatOffered: freezed == frontSeatOffered ? _self.frontSeatOffered : frontSeatOffered // ignore: cast_nullable_to_non_nullable
as bool?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,locationUpdatedAt: freezed == locationUpdatedAt ? _self.locationUpdatedAt : locationUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,modeChangedAt: freezed == modeChangedAt ? _self.modeChangedAt : modeChangedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentTripId: freezed == currentTripId ? _self.currentTripId : currentTripId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

extension CaptainPresencePatterns on CaptainPresence {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptainPresence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptainPresence() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptainPresence value)  $default,){
final _that = this;
switch (_that) {
case _CaptainPresence():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptainPresence value)?  $default,){
final _that = this;
switch (_that) {
case _CaptainPresence() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int captainId, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? vehicleId, @NullableIntFromJson()  int? seatsFromGovernorateId, @NullableIntFromJson()  int? seatsToGovernorateId, @NullableIntFromJson()  int? seatsOffered, @NullableBoolFromJson()  bool? frontSeatOffered, @NullableNumFromJson()  double? lat, @NullableNumFromJson()  double? lng, @NullableNumFromJson()  double? heading, @NullableDateTimeIsoConverter()  DateTime? locationUpdatedAt, @NullableDateTimeIsoConverter()  DateTime? modeChangedAt, @NullableIntFromJson()  int? currentTripId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptainPresence() when $default != null:
return $default(_that.captainId,_that.mode,_that.vehicleId,_that.seatsFromGovernorateId,_that.seatsToGovernorateId,_that.seatsOffered,_that.frontSeatOffered,_that.lat,_that.lng,_that.heading,_that.locationUpdatedAt,_that.modeChangedAt,_that.currentTripId);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int captainId, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? vehicleId, @NullableIntFromJson()  int? seatsFromGovernorateId, @NullableIntFromJson()  int? seatsToGovernorateId, @NullableIntFromJson()  int? seatsOffered, @NullableBoolFromJson()  bool? frontSeatOffered, @NullableNumFromJson()  double? lat, @NullableNumFromJson()  double? lng, @NullableNumFromJson()  double? heading, @NullableDateTimeIsoConverter()  DateTime? locationUpdatedAt, @NullableDateTimeIsoConverter()  DateTime? modeChangedAt, @NullableIntFromJson()  int? currentTripId)  $default,) {final _that = this;
switch (_that) {
case _CaptainPresence():
return $default(_that.captainId,_that.mode,_that.vehicleId,_that.seatsFromGovernorateId,_that.seatsToGovernorateId,_that.seatsOffered,_that.frontSeatOffered,_that.lat,_that.lng,_that.heading,_that.locationUpdatedAt,_that.modeChangedAt,_that.currentTripId);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int captainId, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? vehicleId, @NullableIntFromJson()  int? seatsFromGovernorateId, @NullableIntFromJson()  int? seatsToGovernorateId, @NullableIntFromJson()  int? seatsOffered, @NullableBoolFromJson()  bool? frontSeatOffered, @NullableNumFromJson()  double? lat, @NullableNumFromJson()  double? lng, @NullableNumFromJson()  double? heading, @NullableDateTimeIsoConverter()  DateTime? locationUpdatedAt, @NullableDateTimeIsoConverter()  DateTime? modeChangedAt, @NullableIntFromJson()  int? currentTripId)?  $default,) {final _that = this;
switch (_that) {
case _CaptainPresence() when $default != null:
return $default(_that.captainId,_that.mode,_that.vehicleId,_that.seatsFromGovernorateId,_that.seatsToGovernorateId,_that.seatsOffered,_that.frontSeatOffered,_that.lat,_that.lng,_that.heading,_that.locationUpdatedAt,_that.modeChangedAt,_that.currentTripId);case _:
  return null;
}
}
}

@JsonSerializable()

class _CaptainPresence extends CaptainPresence {
  const _CaptainPresence({@IntFromJson() required this.captainId, @JsonKey(unknownEnumValue: CaptainMode.unknown) this.mode = CaptainMode.offline, @NullableIntFromJson() this.vehicleId, @NullableIntFromJson() this.seatsFromGovernorateId, @NullableIntFromJson() this.seatsToGovernorateId, @NullableIntFromJson() this.seatsOffered, @NullableBoolFromJson() this.frontSeatOffered, @NullableNumFromJson() this.lat, @NullableNumFromJson() this.lng, @NullableNumFromJson() this.heading, @NullableDateTimeIsoConverter() this.locationUpdatedAt, @NullableDateTimeIsoConverter() this.modeChangedAt, @NullableIntFromJson() this.currentTripId}): super._();
  factory _CaptainPresence.fromJson(Map<String, dynamic> json) => _$CaptainPresenceFromJson(json);

@override@IntFromJson() final  int captainId;
@override@JsonKey(unknownEnumValue: CaptainMode.unknown) final  CaptainMode mode;
@override@NullableIntFromJson() final  int? vehicleId;
@override@NullableIntFromJson() final  int? seatsFromGovernorateId;
@override@NullableIntFromJson() final  int? seatsToGovernorateId;
@override@NullableIntFromJson() final  int? seatsOffered;
@override@NullableBoolFromJson() final  bool? frontSeatOffered;
@override@NullableNumFromJson() final  double? lat;
@override@NullableNumFromJson() final  double? lng;
@override@NullableNumFromJson() final  double? heading;
@override@NullableDateTimeIsoConverter() final  DateTime? locationUpdatedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? modeChangedAt;
@override@NullableIntFromJson() final  int? currentTripId;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptainPresenceCopyWith<_CaptainPresence> get copyWith => __$CaptainPresenceCopyWithImpl<_CaptainPresence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptainPresenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptainPresence&&(identical(other.captainId, captainId) || other.captainId == captainId)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.vehicleId, vehicleId) || other.vehicleId == vehicleId)&&(identical(other.seatsFromGovernorateId, seatsFromGovernorateId) || other.seatsFromGovernorateId == seatsFromGovernorateId)&&(identical(other.seatsToGovernorateId, seatsToGovernorateId) || other.seatsToGovernorateId == seatsToGovernorateId)&&(identical(other.seatsOffered, seatsOffered) || other.seatsOffered == seatsOffered)&&(identical(other.frontSeatOffered, frontSeatOffered) || other.frontSeatOffered == frontSeatOffered)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.heading, heading) || other.heading == heading)&&(identical(other.locationUpdatedAt, locationUpdatedAt) || other.locationUpdatedAt == locationUpdatedAt)&&(identical(other.modeChangedAt, modeChangedAt) || other.modeChangedAt == modeChangedAt)&&(identical(other.currentTripId, currentTripId) || other.currentTripId == currentTripId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,captainId,mode,vehicleId,seatsFromGovernorateId,seatsToGovernorateId,seatsOffered,frontSeatOffered,lat,lng,heading,locationUpdatedAt,modeChangedAt,currentTripId);
}

@override
String toString() {
    return 'CaptainPresence(captainId: $captainId, mode: $mode, vehicleId: $vehicleId, seatsFromGovernorateId: $seatsFromGovernorateId, seatsToGovernorateId: $seatsToGovernorateId, seatsOffered: $seatsOffered, frontSeatOffered: $frontSeatOffered, lat: $lat, lng: $lng, heading: $heading, locationUpdatedAt: $locationUpdatedAt, modeChangedAt: $modeChangedAt, currentTripId: $currentTripId)';
}
}

abstract mixin class _$CaptainPresenceCopyWith<$Res> implements $CaptainPresenceCopyWith<$Res> {
  factory _$CaptainPresenceCopyWith(_CaptainPresence value, $Res Function(_CaptainPresence) _then) = __$CaptainPresenceCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int captainId,@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode mode,@NullableIntFromJson() int? vehicleId,@NullableIntFromJson() int? seatsFromGovernorateId,@NullableIntFromJson() int? seatsToGovernorateId,@NullableIntFromJson() int? seatsOffered,@NullableBoolFromJson() bool? frontSeatOffered,@NullableNumFromJson() double? lat,@NullableNumFromJson() double? lng,@NullableNumFromJson() double? heading,@NullableDateTimeIsoConverter() DateTime? locationUpdatedAt,@NullableDateTimeIsoConverter() DateTime? modeChangedAt,@NullableIntFromJson() int? currentTripId
});
}
class __$CaptainPresenceCopyWithImpl<$Res>
    implements _$CaptainPresenceCopyWith<$Res> {
  __$CaptainPresenceCopyWithImpl(this._self, this._then);

  final _CaptainPresence _self;
  final $Res Function(_CaptainPresence) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? captainId = null,Object? mode = null,Object? vehicleId = freezed,Object? seatsFromGovernorateId = freezed,Object? seatsToGovernorateId = freezed,Object? seatsOffered = freezed,Object? frontSeatOffered = freezed,Object? lat = freezed,Object? lng = freezed,Object? heading = freezed,Object? locationUpdatedAt = freezed,Object? modeChangedAt = freezed,Object? currentTripId = freezed,}) {
  return _then(_CaptainPresence(
captainId: null == captainId ? _self.captainId : captainId // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CaptainMode,vehicleId: freezed == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as int?,seatsFromGovernorateId: freezed == seatsFromGovernorateId ? _self.seatsFromGovernorateId : seatsFromGovernorateId // ignore: cast_nullable_to_non_nullable
as int?,seatsToGovernorateId: freezed == seatsToGovernorateId ? _self.seatsToGovernorateId : seatsToGovernorateId // ignore: cast_nullable_to_non_nullable
as int?,seatsOffered: freezed == seatsOffered ? _self.seatsOffered : seatsOffered // ignore: cast_nullable_to_non_nullable
as int?,frontSeatOffered: freezed == frontSeatOffered ? _self.frontSeatOffered : frontSeatOffered // ignore: cast_nullable_to_non_nullable
as bool?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,locationUpdatedAt: freezed == locationUpdatedAt ? _self.locationUpdatedAt : locationUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,modeChangedAt: freezed == modeChangedAt ? _self.modeChangedAt : modeChangedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentTripId: freezed == currentTripId ? _self.currentTripId : currentTripId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

mixin _$CaptainAccountState {
@JsonKey(unknownEnumValue: AccountStatus.unknown) AccountStatus get status;@BoolFromJson() bool get isSuspended;@NumFromJson() double get walletBalance;@BoolFromJson() bool get isWalletLocked;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptainAccountStateCopyWith<CaptainAccountState> get copyWith => _$CaptainAccountStateCopyWithImpl<CaptainAccountState>(this as CaptainAccountState, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as CaptainAccountState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptainAccountState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isSuspended, _this.isSuspended) || other.isSuspended == _this.isSuspended)&&(identical(other.walletBalance, _this.walletBalance) || other.walletBalance == _this.walletBalance)&&(identical(other.isWalletLocked, _this.isWalletLocked) || other.isWalletLocked == _this.isWalletLocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CaptainAccountState;
  return Object.hash(runtimeType,_this.status,_this.isSuspended,_this.walletBalance,_this.isWalletLocked);
}

@override
String toString() {
  final _this = this as CaptainAccountState;
  return 'CaptainAccountState(status: ${_this.status}, isSuspended: ${_this.isSuspended}, walletBalance: ${_this.walletBalance}, isWalletLocked: ${_this.isWalletLocked})';
}
}

abstract mixin class $CaptainAccountStateCopyWith<$Res>  {
  factory $CaptainAccountStateCopyWith(CaptainAccountState value, $Res Function(CaptainAccountState) _then) = _$CaptainAccountStateCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: AccountStatus.unknown) AccountStatus status,@BoolFromJson() bool isSuspended,@NumFromJson() double walletBalance,@BoolFromJson() bool isWalletLocked
});
}
class _$CaptainAccountStateCopyWithImpl<$Res>
    implements $CaptainAccountStateCopyWith<$Res> {
  _$CaptainAccountStateCopyWithImpl(this._self, this._then);

  final CaptainAccountState _self;
  final $Res Function(CaptainAccountState) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? isSuspended = null,Object? walletBalance = null,Object? isWalletLocked = null,}) {
  return _then(CaptainAccountState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus,isSuspended: null == isSuspended ? _self.isSuspended : isSuspended // ignore: cast_nullable_to_non_nullable
as bool,walletBalance: null == walletBalance ? _self.walletBalance : walletBalance // ignore: cast_nullable_to_non_nullable
as double,isWalletLocked: null == isWalletLocked ? _self.isWalletLocked : isWalletLocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

extension CaptainAccountStatePatterns on CaptainAccountState {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptainAccountState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptainAccountState() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptainAccountState value)  $default,){
final _that = this;
switch (_that) {
case _CaptainAccountState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptainAccountState value)?  $default,){
final _that = this;
switch (_that) {
case _CaptainAccountState() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: AccountStatus.unknown)  AccountStatus status, @BoolFromJson()  bool isSuspended, @NumFromJson()  double walletBalance, @BoolFromJson()  bool isWalletLocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptainAccountState() when $default != null:
return $default(_that.status,_that.isSuspended,_that.walletBalance,_that.isWalletLocked);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: AccountStatus.unknown)  AccountStatus status, @BoolFromJson()  bool isSuspended, @NumFromJson()  double walletBalance, @BoolFromJson()  bool isWalletLocked)  $default,) {final _that = this;
switch (_that) {
case _CaptainAccountState():
return $default(_that.status,_that.isSuspended,_that.walletBalance,_that.isWalletLocked);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: AccountStatus.unknown)  AccountStatus status, @BoolFromJson()  bool isSuspended, @NumFromJson()  double walletBalance, @BoolFromJson()  bool isWalletLocked)?  $default,) {final _that = this;
switch (_that) {
case _CaptainAccountState() when $default != null:
return $default(_that.status,_that.isSuspended,_that.walletBalance,_that.isWalletLocked);case _:
  return null;
}
}
}

@JsonSerializable()

class _CaptainAccountState extends CaptainAccountState {
  const _CaptainAccountState({@JsonKey(unknownEnumValue: AccountStatus.unknown) this.status = AccountStatus.pending, @BoolFromJson() this.isSuspended = false, @NumFromJson() this.walletBalance = 0, @BoolFromJson() this.isWalletLocked = false}): super._();
  factory _CaptainAccountState.fromJson(Map<String, dynamic> json) => _$CaptainAccountStateFromJson(json);

@override@JsonKey(unknownEnumValue: AccountStatus.unknown) final  AccountStatus status;
@override@JsonKey()@BoolFromJson() final  bool isSuspended;
@override@JsonKey()@NumFromJson() final  double walletBalance;
@override@JsonKey()@BoolFromJson() final  bool isWalletLocked;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptainAccountStateCopyWith<_CaptainAccountState> get copyWith => __$CaptainAccountStateCopyWithImpl<_CaptainAccountState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptainAccountStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptainAccountState&&(identical(other.status, status) || other.status == status)&&(identical(other.isSuspended, isSuspended) || other.isSuspended == isSuspended)&&(identical(other.walletBalance, walletBalance) || other.walletBalance == walletBalance)&&(identical(other.isWalletLocked, isWalletLocked) || other.isWalletLocked == isWalletLocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,isSuspended,walletBalance,isWalletLocked);
}

@override
String toString() {
    return 'CaptainAccountState(status: $status, isSuspended: $isSuspended, walletBalance: $walletBalance, isWalletLocked: $isWalletLocked)';
}
}

abstract mixin class _$CaptainAccountStateCopyWith<$Res> implements $CaptainAccountStateCopyWith<$Res> {
  factory _$CaptainAccountStateCopyWith(_CaptainAccountState value, $Res Function(_CaptainAccountState) _then) = __$CaptainAccountStateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: AccountStatus.unknown) AccountStatus status,@BoolFromJson() bool isSuspended,@NumFromJson() double walletBalance,@BoolFromJson() bool isWalletLocked
});
}
class __$CaptainAccountStateCopyWithImpl<$Res>
    implements _$CaptainAccountStateCopyWith<$Res> {
  __$CaptainAccountStateCopyWithImpl(this._self, this._then);

  final _CaptainAccountState _self;
  final $Res Function(_CaptainAccountState) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? isSuspended = null,Object? walletBalance = null,Object? isWalletLocked = null,}) {
  return _then(_CaptainAccountState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus,isSuspended: null == isSuspended ? _self.isSuspended : isSuspended // ignore: cast_nullable_to_non_nullable
as bool,walletBalance: null == walletBalance ? _self.walletBalance : walletBalance // ignore: cast_nullable_to_non_nullable
as double,isWalletLocked: null == isWalletLocked ? _self.isWalletLocked : isWalletLocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

mixin _$CaptainStatus {
@IntFromJson() int get captainId;@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode get mode;@NullableIntFromJson() int? get vehicleId;@NullableIntFromJson() int? get seatsFromGovernorateId;@NullableIntFromJson() int? get seatsToGovernorateId;
@NullableIntFromJson() int? get seatsOffered;
@NullableBoolFromJson() bool? get frontSeatOffered;@NullableNumFromJson() double? get lat;@NullableNumFromJson() double? get lng;@NullableNumFromJson() double? get heading;@NullableDateTimeIsoConverter() DateTime? get locationUpdatedAt;@NullableDateTimeIsoConverter() DateTime? get modeChangedAt;@NullableIntFromJson() int? get currentTripId; CaptainAccountState get account;@NullableIntFromJson() int? get activeTripId;@IntFromJson() int get pendingOffers;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptainStatusCopyWith<CaptainStatus> get copyWith => _$CaptainStatusCopyWithImpl<CaptainStatus>(this as CaptainStatus, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as CaptainStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptainStatus&&(identical(other.captainId, _this.captainId) || other.captainId == _this.captainId)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.vehicleId, _this.vehicleId) || other.vehicleId == _this.vehicleId)&&(identical(other.seatsFromGovernorateId, _this.seatsFromGovernorateId) || other.seatsFromGovernorateId == _this.seatsFromGovernorateId)&&(identical(other.seatsToGovernorateId, _this.seatsToGovernorateId) || other.seatsToGovernorateId == _this.seatsToGovernorateId)&&(identical(other.seatsOffered, _this.seatsOffered) || other.seatsOffered == _this.seatsOffered)&&(identical(other.frontSeatOffered, _this.frontSeatOffered) || other.frontSeatOffered == _this.frontSeatOffered)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.heading, _this.heading) || other.heading == _this.heading)&&(identical(other.locationUpdatedAt, _this.locationUpdatedAt) || other.locationUpdatedAt == _this.locationUpdatedAt)&&(identical(other.modeChangedAt, _this.modeChangedAt) || other.modeChangedAt == _this.modeChangedAt)&&(identical(other.currentTripId, _this.currentTripId) || other.currentTripId == _this.currentTripId)&&(identical(other.account, _this.account) || other.account == _this.account)&&(identical(other.activeTripId, _this.activeTripId) || other.activeTripId == _this.activeTripId)&&(identical(other.pendingOffers, _this.pendingOffers) || other.pendingOffers == _this.pendingOffers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CaptainStatus;
  return Object.hash(runtimeType,_this.captainId,_this.mode,_this.vehicleId,_this.seatsFromGovernorateId,_this.seatsToGovernorateId,_this.seatsOffered,_this.frontSeatOffered,_this.lat,_this.lng,_this.heading,_this.locationUpdatedAt,_this.modeChangedAt,_this.currentTripId,_this.account,_this.activeTripId,_this.pendingOffers);
}

@override
String toString() {
  final _this = this as CaptainStatus;
  return 'CaptainStatus(captainId: ${_this.captainId}, mode: ${_this.mode}, vehicleId: ${_this.vehicleId}, seatsFromGovernorateId: ${_this.seatsFromGovernorateId}, seatsToGovernorateId: ${_this.seatsToGovernorateId}, seatsOffered: ${_this.seatsOffered}, frontSeatOffered: ${_this.frontSeatOffered}, lat: ${_this.lat}, lng: ${_this.lng}, heading: ${_this.heading}, locationUpdatedAt: ${_this.locationUpdatedAt}, modeChangedAt: ${_this.modeChangedAt}, currentTripId: ${_this.currentTripId}, account: ${_this.account}, activeTripId: ${_this.activeTripId}, pendingOffers: ${_this.pendingOffers})';
}
}

abstract mixin class $CaptainStatusCopyWith<$Res>  {
  factory $CaptainStatusCopyWith(CaptainStatus value, $Res Function(CaptainStatus) _then) = _$CaptainStatusCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int captainId,@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode mode,@NullableIntFromJson() int? vehicleId,@NullableIntFromJson() int? seatsFromGovernorateId,@NullableIntFromJson() int? seatsToGovernorateId,@NullableIntFromJson() int? seatsOffered,@NullableBoolFromJson() bool? frontSeatOffered,@NullableNumFromJson() double? lat,@NullableNumFromJson() double? lng,@NullableNumFromJson() double? heading,@NullableDateTimeIsoConverter() DateTime? locationUpdatedAt,@NullableDateTimeIsoConverter() DateTime? modeChangedAt,@NullableIntFromJson() int? currentTripId, CaptainAccountState account,@NullableIntFromJson() int? activeTripId,@IntFromJson() int pendingOffers
});

$CaptainAccountStateCopyWith<$Res> get account;
}
class _$CaptainStatusCopyWithImpl<$Res>
    implements $CaptainStatusCopyWith<$Res> {
  _$CaptainStatusCopyWithImpl(this._self, this._then);

  final CaptainStatus _self;
  final $Res Function(CaptainStatus) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? captainId = null,Object? mode = null,Object? vehicleId = freezed,Object? seatsFromGovernorateId = freezed,Object? seatsToGovernorateId = freezed,Object? seatsOffered = freezed,Object? frontSeatOffered = freezed,Object? lat = freezed,Object? lng = freezed,Object? heading = freezed,Object? locationUpdatedAt = freezed,Object? modeChangedAt = freezed,Object? currentTripId = freezed,Object? account = null,Object? activeTripId = freezed,Object? pendingOffers = null,}) {
  return _then(CaptainStatus(
captainId: null == captainId ? _self.captainId : captainId // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CaptainMode,vehicleId: freezed == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as int?,seatsFromGovernorateId: freezed == seatsFromGovernorateId ? _self.seatsFromGovernorateId : seatsFromGovernorateId // ignore: cast_nullable_to_non_nullable
as int?,seatsToGovernorateId: freezed == seatsToGovernorateId ? _self.seatsToGovernorateId : seatsToGovernorateId // ignore: cast_nullable_to_non_nullable
as int?,seatsOffered: freezed == seatsOffered ? _self.seatsOffered : seatsOffered // ignore: cast_nullable_to_non_nullable
as int?,frontSeatOffered: freezed == frontSeatOffered ? _self.frontSeatOffered : frontSeatOffered // ignore: cast_nullable_to_non_nullable
as bool?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,locationUpdatedAt: freezed == locationUpdatedAt ? _self.locationUpdatedAt : locationUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,modeChangedAt: freezed == modeChangedAt ? _self.modeChangedAt : modeChangedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentTripId: freezed == currentTripId ? _self.currentTripId : currentTripId // ignore: cast_nullable_to_non_nullable
as int?,account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as CaptainAccountState,activeTripId: freezed == activeTripId ? _self.activeTripId : activeTripId // ignore: cast_nullable_to_non_nullable
as int?,pendingOffers: null == pendingOffers ? _self.pendingOffers : pendingOffers // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
@override
@pragma('vm:prefer-inline')
$CaptainAccountStateCopyWith<$Res> get account {
  return $CaptainAccountStateCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}

extension CaptainStatusPatterns on CaptainStatus {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptainStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptainStatus() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptainStatus value)  $default,){
final _that = this;
switch (_that) {
case _CaptainStatus():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptainStatus value)?  $default,){
final _that = this;
switch (_that) {
case _CaptainStatus() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int captainId, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? vehicleId, @NullableIntFromJson()  int? seatsFromGovernorateId, @NullableIntFromJson()  int? seatsToGovernorateId, @NullableIntFromJson()  int? seatsOffered, @NullableBoolFromJson()  bool? frontSeatOffered, @NullableNumFromJson()  double? lat, @NullableNumFromJson()  double? lng, @NullableNumFromJson()  double? heading, @NullableDateTimeIsoConverter()  DateTime? locationUpdatedAt, @NullableDateTimeIsoConverter()  DateTime? modeChangedAt, @NullableIntFromJson()  int? currentTripId,  CaptainAccountState account, @NullableIntFromJson()  int? activeTripId, @IntFromJson()  int pendingOffers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptainStatus() when $default != null:
return $default(_that.captainId,_that.mode,_that.vehicleId,_that.seatsFromGovernorateId,_that.seatsToGovernorateId,_that.seatsOffered,_that.frontSeatOffered,_that.lat,_that.lng,_that.heading,_that.locationUpdatedAt,_that.modeChangedAt,_that.currentTripId,_that.account,_that.activeTripId,_that.pendingOffers);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int captainId, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? vehicleId, @NullableIntFromJson()  int? seatsFromGovernorateId, @NullableIntFromJson()  int? seatsToGovernorateId, @NullableIntFromJson()  int? seatsOffered, @NullableBoolFromJson()  bool? frontSeatOffered, @NullableNumFromJson()  double? lat, @NullableNumFromJson()  double? lng, @NullableNumFromJson()  double? heading, @NullableDateTimeIsoConverter()  DateTime? locationUpdatedAt, @NullableDateTimeIsoConverter()  DateTime? modeChangedAt, @NullableIntFromJson()  int? currentTripId,  CaptainAccountState account, @NullableIntFromJson()  int? activeTripId, @IntFromJson()  int pendingOffers)  $default,) {final _that = this;
switch (_that) {
case _CaptainStatus():
return $default(_that.captainId,_that.mode,_that.vehicleId,_that.seatsFromGovernorateId,_that.seatsToGovernorateId,_that.seatsOffered,_that.frontSeatOffered,_that.lat,_that.lng,_that.heading,_that.locationUpdatedAt,_that.modeChangedAt,_that.currentTripId,_that.account,_that.activeTripId,_that.pendingOffers);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int captainId, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? vehicleId, @NullableIntFromJson()  int? seatsFromGovernorateId, @NullableIntFromJson()  int? seatsToGovernorateId, @NullableIntFromJson()  int? seatsOffered, @NullableBoolFromJson()  bool? frontSeatOffered, @NullableNumFromJson()  double? lat, @NullableNumFromJson()  double? lng, @NullableNumFromJson()  double? heading, @NullableDateTimeIsoConverter()  DateTime? locationUpdatedAt, @NullableDateTimeIsoConverter()  DateTime? modeChangedAt, @NullableIntFromJson()  int? currentTripId,  CaptainAccountState account, @NullableIntFromJson()  int? activeTripId, @IntFromJson()  int pendingOffers)?  $default,) {final _that = this;
switch (_that) {
case _CaptainStatus() when $default != null:
return $default(_that.captainId,_that.mode,_that.vehicleId,_that.seatsFromGovernorateId,_that.seatsToGovernorateId,_that.seatsOffered,_that.frontSeatOffered,_that.lat,_that.lng,_that.heading,_that.locationUpdatedAt,_that.modeChangedAt,_that.currentTripId,_that.account,_that.activeTripId,_that.pendingOffers);case _:
  return null;
}
}
}

@JsonSerializable()

class _CaptainStatus extends CaptainStatus {
  const _CaptainStatus({@IntFromJson() required this.captainId, @JsonKey(unknownEnumValue: CaptainMode.unknown) this.mode = CaptainMode.offline, @NullableIntFromJson() this.vehicleId, @NullableIntFromJson() this.seatsFromGovernorateId, @NullableIntFromJson() this.seatsToGovernorateId, @NullableIntFromJson() this.seatsOffered, @NullableBoolFromJson() this.frontSeatOffered, @NullableNumFromJson() this.lat, @NullableNumFromJson() this.lng, @NullableNumFromJson() this.heading, @NullableDateTimeIsoConverter() this.locationUpdatedAt, @NullableDateTimeIsoConverter() this.modeChangedAt, @NullableIntFromJson() this.currentTripId, this.account = const CaptainAccountState(), @NullableIntFromJson() this.activeTripId, @IntFromJson() this.pendingOffers = 0}): super._();
  factory _CaptainStatus.fromJson(Map<String, dynamic> json) => _$CaptainStatusFromJson(json);

@override@IntFromJson() final  int captainId;
@override@JsonKey(unknownEnumValue: CaptainMode.unknown) final  CaptainMode mode;
@override@NullableIntFromJson() final  int? vehicleId;
@override@NullableIntFromJson() final  int? seatsFromGovernorateId;
@override@NullableIntFromJson() final  int? seatsToGovernorateId;
@override@NullableIntFromJson() final  int? seatsOffered;
@override@NullableBoolFromJson() final  bool? frontSeatOffered;
@override@NullableNumFromJson() final  double? lat;
@override@NullableNumFromJson() final  double? lng;
@override@NullableNumFromJson() final  double? heading;
@override@NullableDateTimeIsoConverter() final  DateTime? locationUpdatedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? modeChangedAt;
@override@NullableIntFromJson() final  int? currentTripId;
@override@JsonKey() final  CaptainAccountState account;
@override@NullableIntFromJson() final  int? activeTripId;
@override@JsonKey()@IntFromJson() final  int pendingOffers;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptainStatusCopyWith<_CaptainStatus> get copyWith => __$CaptainStatusCopyWithImpl<_CaptainStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptainStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptainStatus&&(identical(other.captainId, captainId) || other.captainId == captainId)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.vehicleId, vehicleId) || other.vehicleId == vehicleId)&&(identical(other.seatsFromGovernorateId, seatsFromGovernorateId) || other.seatsFromGovernorateId == seatsFromGovernorateId)&&(identical(other.seatsToGovernorateId, seatsToGovernorateId) || other.seatsToGovernorateId == seatsToGovernorateId)&&(identical(other.seatsOffered, seatsOffered) || other.seatsOffered == seatsOffered)&&(identical(other.frontSeatOffered, frontSeatOffered) || other.frontSeatOffered == frontSeatOffered)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.heading, heading) || other.heading == heading)&&(identical(other.locationUpdatedAt, locationUpdatedAt) || other.locationUpdatedAt == locationUpdatedAt)&&(identical(other.modeChangedAt, modeChangedAt) || other.modeChangedAt == modeChangedAt)&&(identical(other.currentTripId, currentTripId) || other.currentTripId == currentTripId)&&(identical(other.account, account) || other.account == account)&&(identical(other.activeTripId, activeTripId) || other.activeTripId == activeTripId)&&(identical(other.pendingOffers, pendingOffers) || other.pendingOffers == pendingOffers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,captainId,mode,vehicleId,seatsFromGovernorateId,seatsToGovernorateId,seatsOffered,frontSeatOffered,lat,lng,heading,locationUpdatedAt,modeChangedAt,currentTripId,account,activeTripId,pendingOffers);
}

@override
String toString() {
    return 'CaptainStatus(captainId: $captainId, mode: $mode, vehicleId: $vehicleId, seatsFromGovernorateId: $seatsFromGovernorateId, seatsToGovernorateId: $seatsToGovernorateId, seatsOffered: $seatsOffered, frontSeatOffered: $frontSeatOffered, lat: $lat, lng: $lng, heading: $heading, locationUpdatedAt: $locationUpdatedAt, modeChangedAt: $modeChangedAt, currentTripId: $currentTripId, account: $account, activeTripId: $activeTripId, pendingOffers: $pendingOffers)';
}
}

abstract mixin class _$CaptainStatusCopyWith<$Res> implements $CaptainStatusCopyWith<$Res> {
  factory _$CaptainStatusCopyWith(_CaptainStatus value, $Res Function(_CaptainStatus) _then) = __$CaptainStatusCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int captainId,@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode mode,@NullableIntFromJson() int? vehicleId,@NullableIntFromJson() int? seatsFromGovernorateId,@NullableIntFromJson() int? seatsToGovernorateId,@NullableIntFromJson() int? seatsOffered,@NullableBoolFromJson() bool? frontSeatOffered,@NullableNumFromJson() double? lat,@NullableNumFromJson() double? lng,@NullableNumFromJson() double? heading,@NullableDateTimeIsoConverter() DateTime? locationUpdatedAt,@NullableDateTimeIsoConverter() DateTime? modeChangedAt,@NullableIntFromJson() int? currentTripId, CaptainAccountState account,@NullableIntFromJson() int? activeTripId,@IntFromJson() int pendingOffers
});

@override $CaptainAccountStateCopyWith<$Res> get account;
}
class __$CaptainStatusCopyWithImpl<$Res>
    implements _$CaptainStatusCopyWith<$Res> {
  __$CaptainStatusCopyWithImpl(this._self, this._then);

  final _CaptainStatus _self;
  final $Res Function(_CaptainStatus) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? captainId = null,Object? mode = null,Object? vehicleId = freezed,Object? seatsFromGovernorateId = freezed,Object? seatsToGovernorateId = freezed,Object? seatsOffered = freezed,Object? frontSeatOffered = freezed,Object? lat = freezed,Object? lng = freezed,Object? heading = freezed,Object? locationUpdatedAt = freezed,Object? modeChangedAt = freezed,Object? currentTripId = freezed,Object? account = null,Object? activeTripId = freezed,Object? pendingOffers = null,}) {
  return _then(_CaptainStatus(
captainId: null == captainId ? _self.captainId : captainId // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CaptainMode,vehicleId: freezed == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as int?,seatsFromGovernorateId: freezed == seatsFromGovernorateId ? _self.seatsFromGovernorateId : seatsFromGovernorateId // ignore: cast_nullable_to_non_nullable
as int?,seatsToGovernorateId: freezed == seatsToGovernorateId ? _self.seatsToGovernorateId : seatsToGovernorateId // ignore: cast_nullable_to_non_nullable
as int?,seatsOffered: freezed == seatsOffered ? _self.seatsOffered : seatsOffered // ignore: cast_nullable_to_non_nullable
as int?,frontSeatOffered: freezed == frontSeatOffered ? _self.frontSeatOffered : frontSeatOffered // ignore: cast_nullable_to_non_nullable
as bool?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,locationUpdatedAt: freezed == locationUpdatedAt ? _self.locationUpdatedAt : locationUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,modeChangedAt: freezed == modeChangedAt ? _self.modeChangedAt : modeChangedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentTripId: freezed == currentTripId ? _self.currentTripId : currentTripId // ignore: cast_nullable_to_non_nullable
as int?,account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as CaptainAccountState,activeTripId: freezed == activeTripId ? _self.activeTripId : activeTripId // ignore: cast_nullable_to_non_nullable
as int?,pendingOffers: null == pendingOffers ? _self.pendingOffers : pendingOffers // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

@override
@pragma('vm:prefer-inline')
$CaptainAccountStateCopyWith<$Res> get account {
  return $CaptainAccountStateCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}

mixin _$SeatRoutePrice {
@IntFromJson() int get vehicleTypeId; String get vehicleTypeNameAr;@IntFromJson() int get seatsCount;@IntFromJson() int get seatPrice;@IntFromJson() int get frontSeatPrice;@NumFromJson() double get frontSeatPercent;
 List<SeatTierPrice> get tiers;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeatRoutePriceCopyWith<SeatRoutePrice> get copyWith => _$SeatRoutePriceCopyWithImpl<SeatRoutePrice>(this as SeatRoutePrice, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as SeatRoutePrice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeatRoutePrice&&(identical(other.vehicleTypeId, _this.vehicleTypeId) || other.vehicleTypeId == _this.vehicleTypeId)&&(identical(other.vehicleTypeNameAr, _this.vehicleTypeNameAr) || other.vehicleTypeNameAr == _this.vehicleTypeNameAr)&&(identical(other.seatsCount, _this.seatsCount) || other.seatsCount == _this.seatsCount)&&(identical(other.seatPrice, _this.seatPrice) || other.seatPrice == _this.seatPrice)&&(identical(other.frontSeatPrice, _this.frontSeatPrice) || other.frontSeatPrice == _this.frontSeatPrice)&&(identical(other.frontSeatPercent, _this.frontSeatPercent) || other.frontSeatPercent == _this.frontSeatPercent)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeatRoutePrice;
  return Object.hash(runtimeType,_this.vehicleTypeId,_this.vehicleTypeNameAr,_this.seatsCount,_this.seatPrice,_this.frontSeatPrice,_this.frontSeatPercent,const DeepCollectionEquality().hash(_this.tiers));
}

@override
String toString() {
  final _this = this as SeatRoutePrice;
  return 'SeatRoutePrice(vehicleTypeId: ${_this.vehicleTypeId}, vehicleTypeNameAr: ${_this.vehicleTypeNameAr}, seatsCount: ${_this.seatsCount}, seatPrice: ${_this.seatPrice}, frontSeatPrice: ${_this.frontSeatPrice}, frontSeatPercent: ${_this.frontSeatPercent}, tiers: ${_this.tiers})';
}
}

abstract mixin class $SeatRoutePriceCopyWith<$Res>  {
  factory $SeatRoutePriceCopyWith(SeatRoutePrice value, $Res Function(SeatRoutePrice) _then) = _$SeatRoutePriceCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int vehicleTypeId, String vehicleTypeNameAr,@IntFromJson() int seatsCount,@IntFromJson() int seatPrice,@IntFromJson() int frontSeatPrice,@NumFromJson() double frontSeatPercent, List<SeatTierPrice> tiers
});
}
class _$SeatRoutePriceCopyWithImpl<$Res>
    implements $SeatRoutePriceCopyWith<$Res> {
  _$SeatRoutePriceCopyWithImpl(this._self, this._then);

  final SeatRoutePrice _self;
  final $Res Function(SeatRoutePrice) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? vehicleTypeId = null,Object? vehicleTypeNameAr = null,Object? seatsCount = null,Object? seatPrice = null,Object? frontSeatPrice = null,Object? frontSeatPercent = null,Object? tiers = null,}) {
  return _then(SeatRoutePrice(
vehicleTypeId: null == vehicleTypeId ? _self.vehicleTypeId : vehicleTypeId // ignore: cast_nullable_to_non_nullable
as int,vehicleTypeNameAr: null == vehicleTypeNameAr ? _self.vehicleTypeNameAr : vehicleTypeNameAr // ignore: cast_nullable_to_non_nullable
as String,seatsCount: null == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int,seatPrice: null == seatPrice ? _self.seatPrice : seatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPrice: null == frontSeatPrice ? _self.frontSeatPrice : frontSeatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPercent: null == frontSeatPercent ? _self.frontSeatPercent : frontSeatPercent // ignore: cast_nullable_to_non_nullable
as double,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<SeatTierPrice>,
  ));
}
}

extension SeatRoutePricePatterns on SeatRoutePrice {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeatRoutePrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeatRoutePrice() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeatRoutePrice value)  $default,){
final _that = this;
switch (_that) {
case _SeatRoutePrice():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeatRoutePrice value)?  $default,){
final _that = this;
switch (_that) {
case _SeatRoutePrice() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int vehicleTypeId,  String vehicleTypeNameAr, @IntFromJson()  int seatsCount, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @NumFromJson()  double frontSeatPercent,  List<SeatTierPrice> tiers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeatRoutePrice() when $default != null:
return $default(_that.vehicleTypeId,_that.vehicleTypeNameAr,_that.seatsCount,_that.seatPrice,_that.frontSeatPrice,_that.frontSeatPercent,_that.tiers);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int vehicleTypeId,  String vehicleTypeNameAr, @IntFromJson()  int seatsCount, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @NumFromJson()  double frontSeatPercent,  List<SeatTierPrice> tiers)  $default,) {final _that = this;
switch (_that) {
case _SeatRoutePrice():
return $default(_that.vehicleTypeId,_that.vehicleTypeNameAr,_that.seatsCount,_that.seatPrice,_that.frontSeatPrice,_that.frontSeatPercent,_that.tiers);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int vehicleTypeId,  String vehicleTypeNameAr, @IntFromJson()  int seatsCount, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @NumFromJson()  double frontSeatPercent,  List<SeatTierPrice> tiers)?  $default,) {final _that = this;
switch (_that) {
case _SeatRoutePrice() when $default != null:
return $default(_that.vehicleTypeId,_that.vehicleTypeNameAr,_that.seatsCount,_that.seatPrice,_that.frontSeatPrice,_that.frontSeatPercent,_that.tiers);case _:
  return null;
}
}
}

@JsonSerializable()

class _SeatRoutePrice implements SeatRoutePrice {
  const _SeatRoutePrice({@IntFromJson() required this.vehicleTypeId, this.vehicleTypeNameAr = '', @IntFromJson() this.seatsCount = 4, @IntFromJson() required this.seatPrice, @IntFromJson() required this.frontSeatPrice, @NumFromJson() this.frontSeatPercent = 0,  List<SeatTierPrice> tiers = const <SeatTierPrice>[]}): _tiers = tiers;
  factory _SeatRoutePrice.fromJson(Map<String, dynamic> json) => _$SeatRoutePriceFromJson(json);

@override@IntFromJson() final  int vehicleTypeId;
@override@JsonKey() final  String vehicleTypeNameAr;
@override@JsonKey()@IntFromJson() final  int seatsCount;
@override@IntFromJson() final  int seatPrice;
@override@IntFromJson() final  int frontSeatPrice;
@override@JsonKey()@NumFromJson() final  double frontSeatPercent;
 final  List<SeatTierPrice> _tiers;
@override@JsonKey() List<SeatTierPrice> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeatRoutePriceCopyWith<_SeatRoutePrice> get copyWith => __$SeatRoutePriceCopyWithImpl<_SeatRoutePrice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeatRoutePriceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeatRoutePrice&&(identical(other.vehicleTypeId, vehicleTypeId) || other.vehicleTypeId == vehicleTypeId)&&(identical(other.vehicleTypeNameAr, vehicleTypeNameAr) || other.vehicleTypeNameAr == vehicleTypeNameAr)&&(identical(other.seatsCount, seatsCount) || other.seatsCount == seatsCount)&&(identical(other.seatPrice, seatPrice) || other.seatPrice == seatPrice)&&(identical(other.frontSeatPrice, frontSeatPrice) || other.frontSeatPrice == frontSeatPrice)&&(identical(other.frontSeatPercent, frontSeatPercent) || other.frontSeatPercent == frontSeatPercent)&&const DeepCollectionEquality().equals(other.tiers, _tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,vehicleTypeId,vehicleTypeNameAr,seatsCount,seatPrice,frontSeatPrice,frontSeatPercent,const DeepCollectionEquality().hash(_tiers));
}

@override
String toString() {
    return 'SeatRoutePrice(vehicleTypeId: $vehicleTypeId, vehicleTypeNameAr: $vehicleTypeNameAr, seatsCount: $seatsCount, seatPrice: $seatPrice, frontSeatPrice: $frontSeatPrice, frontSeatPercent: $frontSeatPercent, tiers: $tiers)';
}
}

abstract mixin class _$SeatRoutePriceCopyWith<$Res> implements $SeatRoutePriceCopyWith<$Res> {
  factory _$SeatRoutePriceCopyWith(_SeatRoutePrice value, $Res Function(_SeatRoutePrice) _then) = __$SeatRoutePriceCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int vehicleTypeId, String vehicleTypeNameAr,@IntFromJson() int seatsCount,@IntFromJson() int seatPrice,@IntFromJson() int frontSeatPrice,@NumFromJson() double frontSeatPercent, List<SeatTierPrice> tiers
});
}
class __$SeatRoutePriceCopyWithImpl<$Res>
    implements _$SeatRoutePriceCopyWith<$Res> {
  __$SeatRoutePriceCopyWithImpl(this._self, this._then);

  final _SeatRoutePrice _self;
  final $Res Function(_SeatRoutePrice) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? vehicleTypeId = null,Object? vehicleTypeNameAr = null,Object? seatsCount = null,Object? seatPrice = null,Object? frontSeatPrice = null,Object? frontSeatPercent = null,Object? tiers = null,}) {
  return _then(_SeatRoutePrice(
vehicleTypeId: null == vehicleTypeId ? _self.vehicleTypeId : vehicleTypeId // ignore: cast_nullable_to_non_nullable
as int,vehicleTypeNameAr: null == vehicleTypeNameAr ? _self.vehicleTypeNameAr : vehicleTypeNameAr // ignore: cast_nullable_to_non_nullable
as String,seatsCount: null == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int,seatPrice: null == seatPrice ? _self.seatPrice : seatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPrice: null == frontSeatPrice ? _self.frontSeatPrice : frontSeatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPercent: null == frontSeatPercent ? _self.frontSeatPercent : frontSeatPercent // ignore: cast_nullable_to_non_nullable
as double,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<SeatTierPrice>,
  ));
}
}

mixin _$SeatTierPrice {
@IntFromJson() int get tierId; String get nameAr;@IntFromJson() int get seatPrice;@IntFromJson() int get frontSeatPrice;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeatTierPriceCopyWith<SeatTierPrice> get copyWith => _$SeatTierPriceCopyWithImpl<SeatTierPrice>(this as SeatTierPrice, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as SeatTierPrice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeatTierPrice&&(identical(other.tierId, _this.tierId) || other.tierId == _this.tierId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.seatPrice, _this.seatPrice) || other.seatPrice == _this.seatPrice)&&(identical(other.frontSeatPrice, _this.frontSeatPrice) || other.frontSeatPrice == _this.frontSeatPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeatTierPrice;
  return Object.hash(runtimeType,_this.tierId,_this.nameAr,_this.seatPrice,_this.frontSeatPrice);
}

@override
String toString() {
  final _this = this as SeatTierPrice;
  return 'SeatTierPrice(tierId: ${_this.tierId}, nameAr: ${_this.nameAr}, seatPrice: ${_this.seatPrice}, frontSeatPrice: ${_this.frontSeatPrice})';
}
}

abstract mixin class $SeatTierPriceCopyWith<$Res>  {
  factory $SeatTierPriceCopyWith(SeatTierPrice value, $Res Function(SeatTierPrice) _then) = _$SeatTierPriceCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int tierId, String nameAr,@IntFromJson() int seatPrice,@IntFromJson() int frontSeatPrice
});
}
class _$SeatTierPriceCopyWithImpl<$Res>
    implements $SeatTierPriceCopyWith<$Res> {
  _$SeatTierPriceCopyWithImpl(this._self, this._then);

  final SeatTierPrice _self;
  final $Res Function(SeatTierPrice) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? tierId = null,Object? nameAr = null,Object? seatPrice = null,Object? frontSeatPrice = null,}) {
  return _then(SeatTierPrice(
tierId: null == tierId ? _self.tierId : tierId // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,seatPrice: null == seatPrice ? _self.seatPrice : seatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPrice: null == frontSeatPrice ? _self.frontSeatPrice : frontSeatPrice // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

extension SeatTierPricePatterns on SeatTierPrice {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeatTierPrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeatTierPrice() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeatTierPrice value)  $default,){
final _that = this;
switch (_that) {
case _SeatTierPrice():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeatTierPrice value)?  $default,){
final _that = this;
switch (_that) {
case _SeatTierPrice() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int tierId,  String nameAr, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeatTierPrice() when $default != null:
return $default(_that.tierId,_that.nameAr,_that.seatPrice,_that.frontSeatPrice);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int tierId,  String nameAr, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice)  $default,) {final _that = this;
switch (_that) {
case _SeatTierPrice():
return $default(_that.tierId,_that.nameAr,_that.seatPrice,_that.frontSeatPrice);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int tierId,  String nameAr, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice)?  $default,) {final _that = this;
switch (_that) {
case _SeatTierPrice() when $default != null:
return $default(_that.tierId,_that.nameAr,_that.seatPrice,_that.frontSeatPrice);case _:
  return null;
}
}
}

@JsonSerializable()

class _SeatTierPrice implements SeatTierPrice {
  const _SeatTierPrice({@IntFromJson() required this.tierId, required this.nameAr, @IntFromJson() required this.seatPrice, @IntFromJson() required this.frontSeatPrice});
  factory _SeatTierPrice.fromJson(Map<String, dynamic> json) => _$SeatTierPriceFromJson(json);

@override@IntFromJson() final  int tierId;
@override final  String nameAr;
@override@IntFromJson() final  int seatPrice;
@override@IntFromJson() final  int frontSeatPrice;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeatTierPriceCopyWith<_SeatTierPrice> get copyWith => __$SeatTierPriceCopyWithImpl<_SeatTierPrice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeatTierPriceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeatTierPrice&&(identical(other.tierId, tierId) || other.tierId == tierId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.seatPrice, seatPrice) || other.seatPrice == seatPrice)&&(identical(other.frontSeatPrice, frontSeatPrice) || other.frontSeatPrice == frontSeatPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tierId,nameAr,seatPrice,frontSeatPrice);
}

@override
String toString() {
    return 'SeatTierPrice(tierId: $tierId, nameAr: $nameAr, seatPrice: $seatPrice, frontSeatPrice: $frontSeatPrice)';
}
}

abstract mixin class _$SeatTierPriceCopyWith<$Res> implements $SeatTierPriceCopyWith<$Res> {
  factory _$SeatTierPriceCopyWith(_SeatTierPrice value, $Res Function(_SeatTierPrice) _then) = __$SeatTierPriceCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int tierId, String nameAr,@IntFromJson() int seatPrice,@IntFromJson() int frontSeatPrice
});
}
class __$SeatTierPriceCopyWithImpl<$Res>
    implements _$SeatTierPriceCopyWith<$Res> {
  __$SeatTierPriceCopyWithImpl(this._self, this._then);

  final _SeatTierPrice _self;
  final $Res Function(_SeatTierPrice) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? tierId = null,Object? nameAr = null,Object? seatPrice = null,Object? frontSeatPrice = null,}) {
  return _then(_SeatTierPrice(
tierId: null == tierId ? _self.tierId : tierId // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,seatPrice: null == seatPrice ? _self.seatPrice : seatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPrice: null == frontSeatPrice ? _self.frontSeatPrice : frontSeatPrice // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

mixin _$LocationPoint {
@NumFromJson() double get lat;@NumFromJson() double get lng;@NullableNumFromJson() double? get heading;@NullableNumFromJson() double? get speed;@NullableNumFromJson() double? get accuracy;@DateTimeIsoConverter() DateTime get recordedAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationPointCopyWith<LocationPoint> get copyWith => _$LocationPointCopyWithImpl<LocationPoint>(this as LocationPoint, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as LocationPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationPoint&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.heading, _this.heading) || other.heading == _this.heading)&&(identical(other.speed, _this.speed) || other.speed == _this.speed)&&(identical(other.accuracy, _this.accuracy) || other.accuracy == _this.accuracy)&&(identical(other.recordedAt, _this.recordedAt) || other.recordedAt == _this.recordedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationPoint;
  return Object.hash(runtimeType,_this.lat,_this.lng,_this.heading,_this.speed,_this.accuracy,_this.recordedAt);
}

@override
String toString() {
  final _this = this as LocationPoint;
  return 'LocationPoint(lat: ${_this.lat}, lng: ${_this.lng}, heading: ${_this.heading}, speed: ${_this.speed}, accuracy: ${_this.accuracy}, recordedAt: ${_this.recordedAt})';
}
}

abstract mixin class $LocationPointCopyWith<$Res>  {
  factory $LocationPointCopyWith(LocationPoint value, $Res Function(LocationPoint) _then) = _$LocationPointCopyWithImpl;
@useResult
$Res call({
@NumFromJson() double lat,@NumFromJson() double lng,@NullableNumFromJson() double? heading,@NullableNumFromJson() double? speed,@NullableNumFromJson() double? accuracy,@DateTimeIsoConverter() DateTime recordedAt
});
}
class _$LocationPointCopyWithImpl<$Res>
    implements $LocationPointCopyWith<$Res> {
  _$LocationPointCopyWithImpl(this._self, this._then);

  final LocationPoint _self;
  final $Res Function(LocationPoint) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,Object? heading = freezed,Object? speed = freezed,Object? accuracy = freezed,Object? recordedAt = null,}) {
  return _then(LocationPoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,speed: freezed == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double?,accuracy: freezed == accuracy ? _self.accuracy : accuracy // ignore: cast_nullable_to_non_nullable
as double?,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
}

extension LocationPointPatterns on LocationPoint {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationPoint() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationPoint value)  $default,){
final _that = this;
switch (_that) {
case _LocationPoint():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationPoint value)?  $default,){
final _that = this;
switch (_that) {
case _LocationPoint() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@NumFromJson()  double lat, @NumFromJson()  double lng, @NullableNumFromJson()  double? heading, @NullableNumFromJson()  double? speed, @NullableNumFromJson()  double? accuracy, @DateTimeIsoConverter()  DateTime recordedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationPoint() when $default != null:
return $default(_that.lat,_that.lng,_that.heading,_that.speed,_that.accuracy,_that.recordedAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@NumFromJson()  double lat, @NumFromJson()  double lng, @NullableNumFromJson()  double? heading, @NullableNumFromJson()  double? speed, @NullableNumFromJson()  double? accuracy, @DateTimeIsoConverter()  DateTime recordedAt)  $default,) {final _that = this;
switch (_that) {
case _LocationPoint():
return $default(_that.lat,_that.lng,_that.heading,_that.speed,_that.accuracy,_that.recordedAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@NumFromJson()  double lat, @NumFromJson()  double lng, @NullableNumFromJson()  double? heading, @NullableNumFromJson()  double? speed, @NullableNumFromJson()  double? accuracy, @DateTimeIsoConverter()  DateTime recordedAt)?  $default,) {final _that = this;
switch (_that) {
case _LocationPoint() when $default != null:
return $default(_that.lat,_that.lng,_that.heading,_that.speed,_that.accuracy,_that.recordedAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _LocationPoint implements LocationPoint {
  const _LocationPoint({@NumFromJson() required this.lat, @NumFromJson() required this.lng, @NullableNumFromJson() this.heading, @NullableNumFromJson() this.speed, @NullableNumFromJson() this.accuracy, @DateTimeIsoConverter() required this.recordedAt});
  factory _LocationPoint.fromJson(Map<String, dynamic> json) => _$LocationPointFromJson(json);

@override@NumFromJson() final  double lat;
@override@NumFromJson() final  double lng;
@override@NullableNumFromJson() final  double? heading;
@override@NullableNumFromJson() final  double? speed;
@override@NullableNumFromJson() final  double? accuracy;
@override@DateTimeIsoConverter() final  DateTime recordedAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationPointCopyWith<_LocationPoint> get copyWith => __$LocationPointCopyWithImpl<_LocationPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationPoint&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.heading, heading) || other.heading == heading)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.accuracy, accuracy) || other.accuracy == accuracy)&&(identical(other.recordedAt, recordedAt) || other.recordedAt == recordedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lat,lng,heading,speed,accuracy,recordedAt);
}

@override
String toString() {
    return 'LocationPoint(lat: $lat, lng: $lng, heading: $heading, speed: $speed, accuracy: $accuracy, recordedAt: $recordedAt)';
}
}

abstract mixin class _$LocationPointCopyWith<$Res> implements $LocationPointCopyWith<$Res> {
  factory _$LocationPointCopyWith(_LocationPoint value, $Res Function(_LocationPoint) _then) = __$LocationPointCopyWithImpl;
@override @useResult
$Res call({
@NumFromJson() double lat,@NumFromJson() double lng,@NullableNumFromJson() double? heading,@NullableNumFromJson() double? speed,@NullableNumFromJson() double? accuracy,@DateTimeIsoConverter() DateTime recordedAt
});
}
class __$LocationPointCopyWithImpl<$Res>
    implements _$LocationPointCopyWith<$Res> {
  __$LocationPointCopyWithImpl(this._self, this._then);

  final _LocationPoint _self;
  final $Res Function(_LocationPoint) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,Object? heading = freezed,Object? speed = freezed,Object? accuracy = freezed,Object? recordedAt = null,}) {
  return _then(_LocationPoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,speed: freezed == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double?,accuracy: freezed == accuracy ? _self.accuracy : accuracy // ignore: cast_nullable_to_non_nullable
as double?,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
}

mixin _$LocationAck {
@IntFromJson() int get accepted;@BoolFromJson() bool get stale;@NullableDateTimeIsoConverter() DateTime? get serverTime;@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode get mode;@NullableIntFromJson() int? get currentTripId;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationAckCopyWith<LocationAck> get copyWith => _$LocationAckCopyWithImpl<LocationAck>(this as LocationAck, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as LocationAck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationAck&&(identical(other.accepted, _this.accepted) || other.accepted == _this.accepted)&&(identical(other.stale, _this.stale) || other.stale == _this.stale)&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.currentTripId, _this.currentTripId) || other.currentTripId == _this.currentTripId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationAck;
  return Object.hash(runtimeType,_this.accepted,_this.stale,_this.serverTime,_this.mode,_this.currentTripId);
}

@override
String toString() {
  final _this = this as LocationAck;
  return 'LocationAck(accepted: ${_this.accepted}, stale: ${_this.stale}, serverTime: ${_this.serverTime}, mode: ${_this.mode}, currentTripId: ${_this.currentTripId})';
}
}

abstract mixin class $LocationAckCopyWith<$Res>  {
  factory $LocationAckCopyWith(LocationAck value, $Res Function(LocationAck) _then) = _$LocationAckCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int accepted,@BoolFromJson() bool stale,@NullableDateTimeIsoConverter() DateTime? serverTime,@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode mode,@NullableIntFromJson() int? currentTripId
});
}
class _$LocationAckCopyWithImpl<$Res>
    implements $LocationAckCopyWith<$Res> {
  _$LocationAckCopyWithImpl(this._self, this._then);

  final LocationAck _self;
  final $Res Function(LocationAck) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? accepted = null,Object? stale = null,Object? serverTime = freezed,Object? mode = null,Object? currentTripId = freezed,}) {
  return _then(LocationAck(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as int,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CaptainMode,currentTripId: freezed == currentTripId ? _self.currentTripId : currentTripId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

extension LocationAckPatterns on LocationAck {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationAck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationAck() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationAck value)  $default,){
final _that = this;
switch (_that) {
case _LocationAck():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationAck value)?  $default,){
final _that = this;
switch (_that) {
case _LocationAck() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int accepted, @BoolFromJson()  bool stale, @NullableDateTimeIsoConverter()  DateTime? serverTime, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? currentTripId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationAck() when $default != null:
return $default(_that.accepted,_that.stale,_that.serverTime,_that.mode,_that.currentTripId);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int accepted, @BoolFromJson()  bool stale, @NullableDateTimeIsoConverter()  DateTime? serverTime, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? currentTripId)  $default,) {final _that = this;
switch (_that) {
case _LocationAck():
return $default(_that.accepted,_that.stale,_that.serverTime,_that.mode,_that.currentTripId);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int accepted, @BoolFromJson()  bool stale, @NullableDateTimeIsoConverter()  DateTime? serverTime, @JsonKey(unknownEnumValue: CaptainMode.unknown)  CaptainMode mode, @NullableIntFromJson()  int? currentTripId)?  $default,) {final _that = this;
switch (_that) {
case _LocationAck() when $default != null:
return $default(_that.accepted,_that.stale,_that.serverTime,_that.mode,_that.currentTripId);case _:
  return null;
}
}
}

@JsonSerializable()

class _LocationAck extends LocationAck {
  const _LocationAck({@IntFromJson() this.accepted = 0, @BoolFromJson() this.stale = false, @NullableDateTimeIsoConverter() this.serverTime, @JsonKey(unknownEnumValue: CaptainMode.unknown) this.mode = CaptainMode.offline, @NullableIntFromJson() this.currentTripId}): super._();
  factory _LocationAck.fromJson(Map<String, dynamic> json) => _$LocationAckFromJson(json);

@override@JsonKey()@IntFromJson() final  int accepted;
@override@JsonKey()@BoolFromJson() final  bool stale;
@override@NullableDateTimeIsoConverter() final  DateTime? serverTime;
@override@JsonKey(unknownEnumValue: CaptainMode.unknown) final  CaptainMode mode;
@override@NullableIntFromJson() final  int? currentTripId;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationAckCopyWith<_LocationAck> get copyWith => __$LocationAckCopyWithImpl<_LocationAck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationAckToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationAck&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.stale, stale) || other.stale == stale)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.currentTripId, currentTripId) || other.currentTripId == currentTripId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accepted,stale,serverTime,mode,currentTripId);
}

@override
String toString() {
    return 'LocationAck(accepted: $accepted, stale: $stale, serverTime: $serverTime, mode: $mode, currentTripId: $currentTripId)';
}
}

abstract mixin class _$LocationAckCopyWith<$Res> implements $LocationAckCopyWith<$Res> {
  factory _$LocationAckCopyWith(_LocationAck value, $Res Function(_LocationAck) _then) = __$LocationAckCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int accepted,@BoolFromJson() bool stale,@NullableDateTimeIsoConverter() DateTime? serverTime,@JsonKey(unknownEnumValue: CaptainMode.unknown) CaptainMode mode,@NullableIntFromJson() int? currentTripId
});
}
class __$LocationAckCopyWithImpl<$Res>
    implements _$LocationAckCopyWith<$Res> {
  __$LocationAckCopyWithImpl(this._self, this._then);

  final _LocationAck _self;
  final $Res Function(_LocationAck) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? accepted = null,Object? stale = null,Object? serverTime = freezed,Object? mode = null,Object? currentTripId = freezed,}) {
  return _then(_LocationAck(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as int,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CaptainMode,currentTripId: freezed == currentTripId ? _self.currentTripId : currentTripId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

mixin _$Offer {
@IntFromJson() int get offerId; Ride get ride;@IntFromJson() int get wave;@DateTimeIsoConverter() DateTime get expiresAt;@NullableIntFromJson() int? get distanceM;@IntFromJson() int get price;@IntFromJson() int get commissionAmount;@IntFromJson() int get captainEarnings; RiderRef? get rider;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferCopyWith<Offer> get copyWith => _$OfferCopyWithImpl<Offer>(this as Offer, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as Offer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Offer&&(identical(other.offerId, _this.offerId) || other.offerId == _this.offerId)&&(identical(other.ride, _this.ride) || other.ride == _this.ride)&&(identical(other.wave, _this.wave) || other.wave == _this.wave)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.distanceM, _this.distanceM) || other.distanceM == _this.distanceM)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.commissionAmount, _this.commissionAmount) || other.commissionAmount == _this.commissionAmount)&&(identical(other.captainEarnings, _this.captainEarnings) || other.captainEarnings == _this.captainEarnings)&&(identical(other.rider, _this.rider) || other.rider == _this.rider));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Offer;
  return Object.hash(runtimeType,_this.offerId,_this.ride,_this.wave,_this.expiresAt,_this.distanceM,_this.price,_this.commissionAmount,_this.captainEarnings,_this.rider);
}

@override
String toString() {
  final _this = this as Offer;
  return 'Offer(offerId: ${_this.offerId}, ride: ${_this.ride}, wave: ${_this.wave}, expiresAt: ${_this.expiresAt}, distanceM: ${_this.distanceM}, price: ${_this.price}, commissionAmount: ${_this.commissionAmount}, captainEarnings: ${_this.captainEarnings}, rider: ${_this.rider})';
}
}

abstract mixin class $OfferCopyWith<$Res>  {
  factory $OfferCopyWith(Offer value, $Res Function(Offer) _then) = _$OfferCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int offerId, Ride ride,@IntFromJson() int wave,@DateTimeIsoConverter() DateTime expiresAt,@NullableIntFromJson() int? distanceM,@IntFromJson() int price,@IntFromJson() int commissionAmount,@IntFromJson() int captainEarnings, RiderRef? rider
});

$RideCopyWith<$Res> get ride;$RiderRefCopyWith<$Res>? get rider;
}
class _$OfferCopyWithImpl<$Res>
    implements $OfferCopyWith<$Res> {
  _$OfferCopyWithImpl(this._self, this._then);

  final Offer _self;
  final $Res Function(Offer) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? offerId = null,Object? ride = null,Object? wave = null,Object? expiresAt = null,Object? distanceM = freezed,Object? price = null,Object? commissionAmount = null,Object? captainEarnings = null,Object? rider = freezed,}) {
  return _then(Offer(
offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as int,ride: null == ride ? _self.ride : ride // ignore: cast_nullable_to_non_nullable
as Ride,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as int,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as int?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,commissionAmount: null == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int,captainEarnings: null == captainEarnings ? _self.captainEarnings : captainEarnings // ignore: cast_nullable_to_non_nullable
as int,rider: freezed == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as RiderRef?,
  ));
}
@override
@pragma('vm:prefer-inline')
$RideCopyWith<$Res> get ride {
  return $RideCopyWith<$Res>(_self.ride, (value) {
    return _then(_self.copyWith(ride: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RiderRefCopyWith<$Res>? get rider {
    if (_self.rider == null) {
    return null;
  }

  return $RiderRefCopyWith<$Res>(_self.rider!, (value) {
    return _then(_self.copyWith(rider: value));
  });
}
}

extension OfferPatterns on Offer {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Offer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Offer value)  $default,){
final _that = this;
switch (_that) {
case _Offer():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Offer value)?  $default,){
final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int offerId,  Ride ride, @IntFromJson()  int wave, @DateTimeIsoConverter()  DateTime expiresAt, @NullableIntFromJson()  int? distanceM, @IntFromJson()  int price, @IntFromJson()  int commissionAmount, @IntFromJson()  int captainEarnings,  RiderRef? rider)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that.offerId,_that.ride,_that.wave,_that.expiresAt,_that.distanceM,_that.price,_that.commissionAmount,_that.captainEarnings,_that.rider);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int offerId,  Ride ride, @IntFromJson()  int wave, @DateTimeIsoConverter()  DateTime expiresAt, @NullableIntFromJson()  int? distanceM, @IntFromJson()  int price, @IntFromJson()  int commissionAmount, @IntFromJson()  int captainEarnings,  RiderRef? rider)  $default,) {final _that = this;
switch (_that) {
case _Offer():
return $default(_that.offerId,_that.ride,_that.wave,_that.expiresAt,_that.distanceM,_that.price,_that.commissionAmount,_that.captainEarnings,_that.rider);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int offerId,  Ride ride, @IntFromJson()  int wave, @DateTimeIsoConverter()  DateTime expiresAt, @NullableIntFromJson()  int? distanceM, @IntFromJson()  int price, @IntFromJson()  int commissionAmount, @IntFromJson()  int captainEarnings,  RiderRef? rider)?  $default,) {final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that.offerId,_that.ride,_that.wave,_that.expiresAt,_that.distanceM,_that.price,_that.commissionAmount,_that.captainEarnings,_that.rider);case _:
  return null;
}
}
}

@JsonSerializable()

class _Offer extends Offer {
  const _Offer({@IntFromJson() required this.offerId, required this.ride, @IntFromJson() this.wave = 1, @DateTimeIsoConverter() required this.expiresAt, @NullableIntFromJson() this.distanceM, @IntFromJson() required this.price, @IntFromJson() required this.commissionAmount, @IntFromJson() required this.captainEarnings, this.rider}): super._();
  factory _Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);

@override@IntFromJson() final  int offerId;
@override final  Ride ride;
@override@JsonKey()@IntFromJson() final  int wave;
@override@DateTimeIsoConverter() final  DateTime expiresAt;
@override@NullableIntFromJson() final  int? distanceM;
@override@IntFromJson() final  int price;
@override@IntFromJson() final  int commissionAmount;
@override@IntFromJson() final  int captainEarnings;
@override final  RiderRef? rider;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferCopyWith<_Offer> get copyWith => __$OfferCopyWithImpl<_Offer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Offer&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.ride, ride) || other.ride == ride)&&(identical(other.wave, wave) || other.wave == wave)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.price, price) || other.price == price)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.captainEarnings, captainEarnings) || other.captainEarnings == captainEarnings)&&(identical(other.rider, rider) || other.rider == rider));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,offerId,ride,wave,expiresAt,distanceM,price,commissionAmount,captainEarnings,rider);
}

@override
String toString() {
    return 'Offer(offerId: $offerId, ride: $ride, wave: $wave, expiresAt: $expiresAt, distanceM: $distanceM, price: $price, commissionAmount: $commissionAmount, captainEarnings: $captainEarnings, rider: $rider)';
}
}

abstract mixin class _$OfferCopyWith<$Res> implements $OfferCopyWith<$Res> {
  factory _$OfferCopyWith(_Offer value, $Res Function(_Offer) _then) = __$OfferCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int offerId, Ride ride,@IntFromJson() int wave,@DateTimeIsoConverter() DateTime expiresAt,@NullableIntFromJson() int? distanceM,@IntFromJson() int price,@IntFromJson() int commissionAmount,@IntFromJson() int captainEarnings, RiderRef? rider
});

@override $RideCopyWith<$Res> get ride;@override $RiderRefCopyWith<$Res>? get rider;
}
class __$OfferCopyWithImpl<$Res>
    implements _$OfferCopyWith<$Res> {
  __$OfferCopyWithImpl(this._self, this._then);

  final _Offer _self;
  final $Res Function(_Offer) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? offerId = null,Object? ride = null,Object? wave = null,Object? expiresAt = null,Object? distanceM = freezed,Object? price = null,Object? commissionAmount = null,Object? captainEarnings = null,Object? rider = freezed,}) {
  return _then(_Offer(
offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as int,ride: null == ride ? _self.ride : ride // ignore: cast_nullable_to_non_nullable
as Ride,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as int,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as int?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,commissionAmount: null == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int,captainEarnings: null == captainEarnings ? _self.captainEarnings : captainEarnings // ignore: cast_nullable_to_non_nullable
as int,rider: freezed == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as RiderRef?,
  ));
}

@override
@pragma('vm:prefer-inline')
$RideCopyWith<$Res> get ride {
  return $RideCopyWith<$Res>(_self.ride, (value) {
    return _then(_self.copyWith(ride: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RiderRefCopyWith<$Res>? get rider {
    if (_self.rider == null) {
    return null;
  }

  return $RiderRefCopyWith<$Res>(_self.rider!, (value) {
    return _then(_self.copyWith(rider: value));
  });
}
}

mixin _$TripRide {
 Ride get ride; RiderRef? get rider; RidePoint? get pickup;@NullableIntFromJson() int? get pickupOrder;@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus get status;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripRideCopyWith<TripRide> get copyWith => _$TripRideCopyWithImpl<TripRide>(this as TripRide, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as TripRide;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripRide&&(identical(other.ride, _this.ride) || other.ride == _this.ride)&&(identical(other.rider, _this.rider) || other.rider == _this.rider)&&(identical(other.pickup, _this.pickup) || other.pickup == _this.pickup)&&(identical(other.pickupOrder, _this.pickupOrder) || other.pickupOrder == _this.pickupOrder)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripRide;
  return Object.hash(runtimeType,_this.ride,_this.rider,_this.pickup,_this.pickupOrder,_this.status);
}

@override
String toString() {
  final _this = this as TripRide;
  return 'TripRide(ride: ${_this.ride}, rider: ${_this.rider}, pickup: ${_this.pickup}, pickupOrder: ${_this.pickupOrder}, status: ${_this.status})';
}
}

abstract mixin class $TripRideCopyWith<$Res>  {
  factory $TripRideCopyWith(TripRide value, $Res Function(TripRide) _then) = _$TripRideCopyWithImpl;
@useResult
$Res call({
 Ride ride, RiderRef? rider, RidePoint? pickup,@NullableIntFromJson() int? pickupOrder,@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus status
});

$RideCopyWith<$Res> get ride;$RiderRefCopyWith<$Res>? get rider;$RidePointCopyWith<$Res>? get pickup;
}
class _$TripRideCopyWithImpl<$Res>
    implements $TripRideCopyWith<$Res> {
  _$TripRideCopyWithImpl(this._self, this._then);

  final TripRide _self;
  final $Res Function(TripRide) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? ride = null,Object? rider = freezed,Object? pickup = freezed,Object? pickupOrder = freezed,Object? status = null,}) {
  return _then(TripRide(
ride: null == ride ? _self.ride : ride // ignore: cast_nullable_to_non_nullable
as Ride,rider: freezed == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as RiderRef?,pickup: freezed == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as RidePoint?,pickupOrder: freezed == pickupOrder ? _self.pickupOrder : pickupOrder // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RideStatus,
  ));
}
@override
@pragma('vm:prefer-inline')
$RideCopyWith<$Res> get ride {
  return $RideCopyWith<$Res>(_self.ride, (value) {
    return _then(_self.copyWith(ride: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RiderRefCopyWith<$Res>? get rider {
    if (_self.rider == null) {
    return null;
  }

  return $RiderRefCopyWith<$Res>(_self.rider!, (value) {
    return _then(_self.copyWith(rider: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res>? get pickup {
    if (_self.pickup == null) {
    return null;
  }

  return $RidePointCopyWith<$Res>(_self.pickup!, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}
}

extension TripRidePatterns on TripRide {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripRide value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripRide() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripRide value)  $default,){
final _that = this;
switch (_that) {
case _TripRide():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripRide value)?  $default,){
final _that = this;
switch (_that) {
case _TripRide() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Ride ride,  RiderRef? rider,  RidePoint? pickup, @NullableIntFromJson()  int? pickupOrder, @JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripRide() when $default != null:
return $default(_that.ride,_that.rider,_that.pickup,_that.pickupOrder,_that.status);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Ride ride,  RiderRef? rider,  RidePoint? pickup, @NullableIntFromJson()  int? pickupOrder, @JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status)  $default,) {final _that = this;
switch (_that) {
case _TripRide():
return $default(_that.ride,_that.rider,_that.pickup,_that.pickupOrder,_that.status);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Ride ride,  RiderRef? rider,  RidePoint? pickup, @NullableIntFromJson()  int? pickupOrder, @JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status)?  $default,) {final _that = this;
switch (_that) {
case _TripRide() when $default != null:
return $default(_that.ride,_that.rider,_that.pickup,_that.pickupOrder,_that.status);case _:
  return null;
}
}
}

@JsonSerializable()

class _TripRide extends TripRide {
  const _TripRide({required this.ride, this.rider, this.pickup, @NullableIntFromJson() this.pickupOrder, @JsonKey(unknownEnumValue: RideStatus.unknown) required this.status}): super._();
  factory _TripRide.fromJson(Map<String, dynamic> json) => _$TripRideFromJson(json);

@override final  Ride ride;
@override final  RiderRef? rider;
@override final  RidePoint? pickup;
@override@NullableIntFromJson() final  int? pickupOrder;
@override@JsonKey(unknownEnumValue: RideStatus.unknown) final  RideStatus status;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripRideCopyWith<_TripRide> get copyWith => __$TripRideCopyWithImpl<_TripRide>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripRideToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripRide&&(identical(other.ride, ride) || other.ride == ride)&&(identical(other.rider, rider) || other.rider == rider)&&(identical(other.pickup, pickup) || other.pickup == pickup)&&(identical(other.pickupOrder, pickupOrder) || other.pickupOrder == pickupOrder)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ride,rider,pickup,pickupOrder,status);
}

@override
String toString() {
    return 'TripRide(ride: $ride, rider: $rider, pickup: $pickup, pickupOrder: $pickupOrder, status: $status)';
}
}

abstract mixin class _$TripRideCopyWith<$Res> implements $TripRideCopyWith<$Res> {
  factory _$TripRideCopyWith(_TripRide value, $Res Function(_TripRide) _then) = __$TripRideCopyWithImpl;
@override @useResult
$Res call({
 Ride ride, RiderRef? rider, RidePoint? pickup,@NullableIntFromJson() int? pickupOrder,@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus status
});

@override $RideCopyWith<$Res> get ride;@override $RiderRefCopyWith<$Res>? get rider;@override $RidePointCopyWith<$Res>? get pickup;
}
class __$TripRideCopyWithImpl<$Res>
    implements _$TripRideCopyWith<$Res> {
  __$TripRideCopyWithImpl(this._self, this._then);

  final _TripRide _self;
  final $Res Function(_TripRide) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? ride = null,Object? rider = freezed,Object? pickup = freezed,Object? pickupOrder = freezed,Object? status = null,}) {
  return _then(_TripRide(
ride: null == ride ? _self.ride : ride // ignore: cast_nullable_to_non_nullable
as Ride,rider: freezed == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as RiderRef?,pickup: freezed == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as RidePoint?,pickupOrder: freezed == pickupOrder ? _self.pickupOrder : pickupOrder // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RideStatus,
  ));
}

@override
@pragma('vm:prefer-inline')
$RideCopyWith<$Res> get ride {
  return $RideCopyWith<$Res>(_self.ride, (value) {
    return _then(_self.copyWith(ride: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RiderRefCopyWith<$Res>? get rider {
    if (_self.rider == null) {
    return null;
  }

  return $RiderRefCopyWith<$Res>(_self.rider!, (value) {
    return _then(_self.copyWith(rider: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res>? get pickup {
    if (_self.pickup == null) {
    return null;
  }

  return $RidePointCopyWith<$Res>(_self.pickup!, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}
}

mixin _$CaptainTrip {
@IntFromJson() int get id;@JsonKey(unknownEnumValue: TripStatus.unknown) TripStatus get status;@JsonKey(unknownEnumValue: TripMode.unknown) TripMode get mode; TripVehicle? get vehicle;
 TierRef? get tier; GovernorateRef? get fromGovernorate; GovernorateRef? get toGovernorate;@NullableIntFromJson() int? get seatsTotal;@IntFromJson() int get seatsTaken;
@BoolFromJson() bool get frontSeatOpen;@BoolFromJson() bool get frontSeatTaken;@NullableDateTimeIsoConverter() DateTime? get scheduledAt;@NullableDateTimeIsoConverter() DateTime? get departedAt;@NullableDateTimeIsoConverter() DateTime? get startedAt;@NullableDateTimeIsoConverter() DateTime? get completedAt;@IntFromJson() int get cashTotal; List<TripRide> get rides;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptainTripCopyWith<CaptainTrip> get copyWith => _$CaptainTripCopyWithImpl<CaptainTrip>(this as CaptainTrip, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as CaptainTrip;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptainTrip&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.vehicle, _this.vehicle) || other.vehicle == _this.vehicle)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.fromGovernorate, _this.fromGovernorate) || other.fromGovernorate == _this.fromGovernorate)&&(identical(other.toGovernorate, _this.toGovernorate) || other.toGovernorate == _this.toGovernorate)&&(identical(other.seatsTotal, _this.seatsTotal) || other.seatsTotal == _this.seatsTotal)&&(identical(other.seatsTaken, _this.seatsTaken) || other.seatsTaken == _this.seatsTaken)&&(identical(other.frontSeatOpen, _this.frontSeatOpen) || other.frontSeatOpen == _this.frontSeatOpen)&&(identical(other.frontSeatTaken, _this.frontSeatTaken) || other.frontSeatTaken == _this.frontSeatTaken)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.departedAt, _this.departedAt) || other.departedAt == _this.departedAt)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.cashTotal, _this.cashTotal) || other.cashTotal == _this.cashTotal)&&const DeepCollectionEquality().equals(other.rides, _this.rides));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CaptainTrip;
  return Object.hash(runtimeType,_this.id,_this.status,_this.mode,_this.vehicle,_this.tier,_this.fromGovernorate,_this.toGovernorate,_this.seatsTotal,_this.seatsTaken,_this.frontSeatOpen,_this.frontSeatTaken,_this.scheduledAt,_this.departedAt,_this.startedAt,_this.completedAt,_this.cashTotal,const DeepCollectionEquality().hash(_this.rides));
}

@override
String toString() {
  final _this = this as CaptainTrip;
  return 'CaptainTrip(id: ${_this.id}, status: ${_this.status}, mode: ${_this.mode}, vehicle: ${_this.vehicle}, tier: ${_this.tier}, fromGovernorate: ${_this.fromGovernorate}, toGovernorate: ${_this.toGovernorate}, seatsTotal: ${_this.seatsTotal}, seatsTaken: ${_this.seatsTaken}, frontSeatOpen: ${_this.frontSeatOpen}, frontSeatTaken: ${_this.frontSeatTaken}, scheduledAt: ${_this.scheduledAt}, departedAt: ${_this.departedAt}, startedAt: ${_this.startedAt}, completedAt: ${_this.completedAt}, cashTotal: ${_this.cashTotal}, rides: ${_this.rides})';
}
}

abstract mixin class $CaptainTripCopyWith<$Res>  {
  factory $CaptainTripCopyWith(CaptainTrip value, $Res Function(CaptainTrip) _then) = _$CaptainTripCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id,@JsonKey(unknownEnumValue: TripStatus.unknown) TripStatus status,@JsonKey(unknownEnumValue: TripMode.unknown) TripMode mode, TripVehicle? vehicle, TierRef? tier, GovernorateRef? fromGovernorate, GovernorateRef? toGovernorate,@NullableIntFromJson() int? seatsTotal,@IntFromJson() int seatsTaken,@BoolFromJson() bool frontSeatOpen,@BoolFromJson() bool frontSeatTaken,@NullableDateTimeIsoConverter() DateTime? scheduledAt,@NullableDateTimeIsoConverter() DateTime? departedAt,@NullableDateTimeIsoConverter() DateTime? startedAt,@NullableDateTimeIsoConverter() DateTime? completedAt,@IntFromJson() int cashTotal, List<TripRide> rides
});

$TripVehicleCopyWith<$Res>? get vehicle;$TierRefCopyWith<$Res>? get tier;$GovernorateRefCopyWith<$Res>? get fromGovernorate;$GovernorateRefCopyWith<$Res>? get toGovernorate;
}
class _$CaptainTripCopyWithImpl<$Res>
    implements $CaptainTripCopyWith<$Res> {
  _$CaptainTripCopyWithImpl(this._self, this._then);

  final CaptainTrip _self;
  final $Res Function(CaptainTrip) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? mode = null,Object? vehicle = freezed,Object? tier = freezed,Object? fromGovernorate = freezed,Object? toGovernorate = freezed,Object? seatsTotal = freezed,Object? seatsTaken = null,Object? frontSeatOpen = null,Object? frontSeatTaken = null,Object? scheduledAt = freezed,Object? departedAt = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? cashTotal = null,Object? rides = null,}) {
  return _then(CaptainTrip(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TripStatus,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as TripMode,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as TripVehicle?,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as TierRef?,fromGovernorate: freezed == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,toGovernorate: freezed == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,seatsTotal: freezed == seatsTotal ? _self.seatsTotal : seatsTotal // ignore: cast_nullable_to_non_nullable
as int?,seatsTaken: null == seatsTaken ? _self.seatsTaken : seatsTaken // ignore: cast_nullable_to_non_nullable
as int,frontSeatOpen: null == frontSeatOpen ? _self.frontSeatOpen : frontSeatOpen // ignore: cast_nullable_to_non_nullable
as bool,frontSeatTaken: null == frontSeatTaken ? _self.frontSeatTaken : frontSeatTaken // ignore: cast_nullable_to_non_nullable
as bool,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,departedAt: freezed == departedAt ? _self.departedAt : departedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cashTotal: null == cashTotal ? _self.cashTotal : cashTotal // ignore: cast_nullable_to_non_nullable
as int,rides: null == rides ? _self.rides : rides // ignore: cast_nullable_to_non_nullable
as List<TripRide>,
  ));
}
@override
@pragma('vm:prefer-inline')
$TripVehicleCopyWith<$Res>? get vehicle {
    if (_self.vehicle == null) {
    return null;
  }

  return $TripVehicleCopyWith<$Res>(_self.vehicle!, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}
@override
@pragma('vm:prefer-inline')
$TierRefCopyWith<$Res>? get tier {
    if (_self.tier == null) {
    return null;
  }

  return $TierRefCopyWith<$Res>(_self.tier!, (value) {
    return _then(_self.copyWith(tier: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res>? get fromGovernorate {
    if (_self.fromGovernorate == null) {
    return null;
  }

  return $GovernorateRefCopyWith<$Res>(_self.fromGovernorate!, (value) {
    return _then(_self.copyWith(fromGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res>? get toGovernorate {
    if (_self.toGovernorate == null) {
    return null;
  }

  return $GovernorateRefCopyWith<$Res>(_self.toGovernorate!, (value) {
    return _then(_self.copyWith(toGovernorate: value));
  });
}
}

extension CaptainTripPatterns on CaptainTrip {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptainTrip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptainTrip() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptainTrip value)  $default,){
final _that = this;
switch (_that) {
case _CaptainTrip():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptainTrip value)?  $default,){
final _that = this;
switch (_that) {
case _CaptainTrip() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: TripStatus.unknown)  TripStatus status, @JsonKey(unknownEnumValue: TripMode.unknown)  TripMode mode,  TripVehicle? vehicle,  TierRef? tier,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableIntFromJson()  int? seatsTotal, @IntFromJson()  int seatsTaken, @BoolFromJson()  bool frontSeatOpen, @BoolFromJson()  bool frontSeatTaken, @NullableDateTimeIsoConverter()  DateTime? scheduledAt, @NullableDateTimeIsoConverter()  DateTime? departedAt, @NullableDateTimeIsoConverter()  DateTime? startedAt, @NullableDateTimeIsoConverter()  DateTime? completedAt, @IntFromJson()  int cashTotal,  List<TripRide> rides)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptainTrip() when $default != null:
return $default(_that.id,_that.status,_that.mode,_that.vehicle,_that.tier,_that.fromGovernorate,_that.toGovernorate,_that.seatsTotal,_that.seatsTaken,_that.frontSeatOpen,_that.frontSeatTaken,_that.scheduledAt,_that.departedAt,_that.startedAt,_that.completedAt,_that.cashTotal,_that.rides);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: TripStatus.unknown)  TripStatus status, @JsonKey(unknownEnumValue: TripMode.unknown)  TripMode mode,  TripVehicle? vehicle,  TierRef? tier,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableIntFromJson()  int? seatsTotal, @IntFromJson()  int seatsTaken, @BoolFromJson()  bool frontSeatOpen, @BoolFromJson()  bool frontSeatTaken, @NullableDateTimeIsoConverter()  DateTime? scheduledAt, @NullableDateTimeIsoConverter()  DateTime? departedAt, @NullableDateTimeIsoConverter()  DateTime? startedAt, @NullableDateTimeIsoConverter()  DateTime? completedAt, @IntFromJson()  int cashTotal,  List<TripRide> rides)  $default,) {final _that = this;
switch (_that) {
case _CaptainTrip():
return $default(_that.id,_that.status,_that.mode,_that.vehicle,_that.tier,_that.fromGovernorate,_that.toGovernorate,_that.seatsTotal,_that.seatsTaken,_that.frontSeatOpen,_that.frontSeatTaken,_that.scheduledAt,_that.departedAt,_that.startedAt,_that.completedAt,_that.cashTotal,_that.rides);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: TripStatus.unknown)  TripStatus status, @JsonKey(unknownEnumValue: TripMode.unknown)  TripMode mode,  TripVehicle? vehicle,  TierRef? tier,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableIntFromJson()  int? seatsTotal, @IntFromJson()  int seatsTaken, @BoolFromJson()  bool frontSeatOpen, @BoolFromJson()  bool frontSeatTaken, @NullableDateTimeIsoConverter()  DateTime? scheduledAt, @NullableDateTimeIsoConverter()  DateTime? departedAt, @NullableDateTimeIsoConverter()  DateTime? startedAt, @NullableDateTimeIsoConverter()  DateTime? completedAt, @IntFromJson()  int cashTotal,  List<TripRide> rides)?  $default,) {final _that = this;
switch (_that) {
case _CaptainTrip() when $default != null:
return $default(_that.id,_that.status,_that.mode,_that.vehicle,_that.tier,_that.fromGovernorate,_that.toGovernorate,_that.seatsTotal,_that.seatsTaken,_that.frontSeatOpen,_that.frontSeatTaken,_that.scheduledAt,_that.departedAt,_that.startedAt,_that.completedAt,_that.cashTotal,_that.rides);case _:
  return null;
}
}
}

@JsonSerializable()

class _CaptainTrip extends CaptainTrip {
  const _CaptainTrip({@IntFromJson() required this.id, @JsonKey(unknownEnumValue: TripStatus.unknown) required this.status, @JsonKey(unknownEnumValue: TripMode.unknown) this.mode = TripMode.fullCar, this.vehicle, this.tier, this.fromGovernorate, this.toGovernorate, @NullableIntFromJson() this.seatsTotal, @IntFromJson() this.seatsTaken = 0, @BoolFromJson() this.frontSeatOpen = false, @BoolFromJson() this.frontSeatTaken = false, @NullableDateTimeIsoConverter() this.scheduledAt, @NullableDateTimeIsoConverter() this.departedAt, @NullableDateTimeIsoConverter() this.startedAt, @NullableDateTimeIsoConverter() this.completedAt, @IntFromJson() this.cashTotal = 0,  List<TripRide> rides = const <TripRide>[]}): _rides = rides,super._();
  factory _CaptainTrip.fromJson(Map<String, dynamic> json) => _$CaptainTripFromJson(json);

@override@IntFromJson() final  int id;
@override@JsonKey(unknownEnumValue: TripStatus.unknown) final  TripStatus status;
@override@JsonKey(unknownEnumValue: TripMode.unknown) final  TripMode mode;
@override final  TripVehicle? vehicle;
@override final  TierRef? tier;
@override final  GovernorateRef? fromGovernorate;
@override final  GovernorateRef? toGovernorate;
@override@NullableIntFromJson() final  int? seatsTotal;
@override@JsonKey()@IntFromJson() final  int seatsTaken;
@override@JsonKey()@BoolFromJson() final  bool frontSeatOpen;
@override@JsonKey()@BoolFromJson() final  bool frontSeatTaken;
@override@NullableDateTimeIsoConverter() final  DateTime? scheduledAt;
@override@NullableDateTimeIsoConverter() final  DateTime? departedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? startedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? completedAt;
@override@JsonKey()@IntFromJson() final  int cashTotal;
 final  List<TripRide> _rides;
@override@JsonKey() List<TripRide> get rides {
  if (_rides is EqualUnmodifiableListView) return _rides;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rides);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptainTripCopyWith<_CaptainTrip> get copyWith => __$CaptainTripCopyWithImpl<_CaptainTrip>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptainTripToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptainTrip&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.vehicle, vehicle) || other.vehicle == vehicle)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.fromGovernorate, fromGovernorate) || other.fromGovernorate == fromGovernorate)&&(identical(other.toGovernorate, toGovernorate) || other.toGovernorate == toGovernorate)&&(identical(other.seatsTotal, seatsTotal) || other.seatsTotal == seatsTotal)&&(identical(other.seatsTaken, seatsTaken) || other.seatsTaken == seatsTaken)&&(identical(other.frontSeatOpen, frontSeatOpen) || other.frontSeatOpen == frontSeatOpen)&&(identical(other.frontSeatTaken, frontSeatTaken) || other.frontSeatTaken == frontSeatTaken)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.departedAt, departedAt) || other.departedAt == departedAt)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.cashTotal, cashTotal) || other.cashTotal == cashTotal)&&const DeepCollectionEquality().equals(other.rides, _rides));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,mode,vehicle,tier,fromGovernorate,toGovernorate,seatsTotal,seatsTaken,frontSeatOpen,frontSeatTaken,scheduledAt,departedAt,startedAt,completedAt,cashTotal,const DeepCollectionEquality().hash(_rides));
}

@override
String toString() {
    return 'CaptainTrip(id: $id, status: $status, mode: $mode, vehicle: $vehicle, tier: $tier, fromGovernorate: $fromGovernorate, toGovernorate: $toGovernorate, seatsTotal: $seatsTotal, seatsTaken: $seatsTaken, frontSeatOpen: $frontSeatOpen, frontSeatTaken: $frontSeatTaken, scheduledAt: $scheduledAt, departedAt: $departedAt, startedAt: $startedAt, completedAt: $completedAt, cashTotal: $cashTotal, rides: $rides)';
}
}

abstract mixin class _$CaptainTripCopyWith<$Res> implements $CaptainTripCopyWith<$Res> {
  factory _$CaptainTripCopyWith(_CaptainTrip value, $Res Function(_CaptainTrip) _then) = __$CaptainTripCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id,@JsonKey(unknownEnumValue: TripStatus.unknown) TripStatus status,@JsonKey(unknownEnumValue: TripMode.unknown) TripMode mode, TripVehicle? vehicle, TierRef? tier, GovernorateRef? fromGovernorate, GovernorateRef? toGovernorate,@NullableIntFromJson() int? seatsTotal,@IntFromJson() int seatsTaken,@BoolFromJson() bool frontSeatOpen,@BoolFromJson() bool frontSeatTaken,@NullableDateTimeIsoConverter() DateTime? scheduledAt,@NullableDateTimeIsoConverter() DateTime? departedAt,@NullableDateTimeIsoConverter() DateTime? startedAt,@NullableDateTimeIsoConverter() DateTime? completedAt,@IntFromJson() int cashTotal, List<TripRide> rides
});

@override $TripVehicleCopyWith<$Res>? get vehicle;@override $TierRefCopyWith<$Res>? get tier;@override $GovernorateRefCopyWith<$Res>? get fromGovernorate;@override $GovernorateRefCopyWith<$Res>? get toGovernorate;
}
class __$CaptainTripCopyWithImpl<$Res>
    implements _$CaptainTripCopyWith<$Res> {
  __$CaptainTripCopyWithImpl(this._self, this._then);

  final _CaptainTrip _self;
  final $Res Function(_CaptainTrip) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? mode = null,Object? vehicle = freezed,Object? tier = freezed,Object? fromGovernorate = freezed,Object? toGovernorate = freezed,Object? seatsTotal = freezed,Object? seatsTaken = null,Object? frontSeatOpen = null,Object? frontSeatTaken = null,Object? scheduledAt = freezed,Object? departedAt = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? cashTotal = null,Object? rides = null,}) {
  return _then(_CaptainTrip(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TripStatus,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as TripMode,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as TripVehicle?,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as TierRef?,fromGovernorate: freezed == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,toGovernorate: freezed == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,seatsTotal: freezed == seatsTotal ? _self.seatsTotal : seatsTotal // ignore: cast_nullable_to_non_nullable
as int?,seatsTaken: null == seatsTaken ? _self.seatsTaken : seatsTaken // ignore: cast_nullable_to_non_nullable
as int,frontSeatOpen: null == frontSeatOpen ? _self.frontSeatOpen : frontSeatOpen // ignore: cast_nullable_to_non_nullable
as bool,frontSeatTaken: null == frontSeatTaken ? _self.frontSeatTaken : frontSeatTaken // ignore: cast_nullable_to_non_nullable
as bool,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,departedAt: freezed == departedAt ? _self.departedAt : departedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cashTotal: null == cashTotal ? _self.cashTotal : cashTotal // ignore: cast_nullable_to_non_nullable
as int,rides: null == rides ? _self._rides : rides // ignore: cast_nullable_to_non_nullable
as List<TripRide>,
  ));
}

@override
@pragma('vm:prefer-inline')
$TripVehicleCopyWith<$Res>? get vehicle {
    if (_self.vehicle == null) {
    return null;
  }

  return $TripVehicleCopyWith<$Res>(_self.vehicle!, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}
@override
@pragma('vm:prefer-inline')
$TierRefCopyWith<$Res>? get tier {
    if (_self.tier == null) {
    return null;
  }

  return $TierRefCopyWith<$Res>(_self.tier!, (value) {
    return _then(_self.copyWith(tier: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res>? get fromGovernorate {
    if (_self.fromGovernorate == null) {
    return null;
  }

  return $GovernorateRefCopyWith<$Res>(_self.fromGovernorate!, (value) {
    return _then(_self.copyWith(fromGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res>? get toGovernorate {
    if (_self.toGovernorate == null) {
    return null;
  }

  return $GovernorateRefCopyWith<$Res>(_self.toGovernorate!, (value) {
    return _then(_self.copyWith(toGovernorate: value));
  });
}
}

mixin _$TripVehicle {
@NullableIntFromJson() int? get id; String? get brand; String? get model; String? get plate;@NullableIntFromJson() int? get seatsCount;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripVehicleCopyWith<TripVehicle> get copyWith => _$TripVehicleCopyWithImpl<TripVehicle>(this as TripVehicle, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as TripVehicle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripVehicle&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.plate, _this.plate) || other.plate == _this.plate)&&(identical(other.seatsCount, _this.seatsCount) || other.seatsCount == _this.seatsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripVehicle;
  return Object.hash(runtimeType,_this.id,_this.brand,_this.model,_this.plate,_this.seatsCount);
}

@override
String toString() {
  final _this = this as TripVehicle;
  return 'TripVehicle(id: ${_this.id}, brand: ${_this.brand}, model: ${_this.model}, plate: ${_this.plate}, seatsCount: ${_this.seatsCount})';
}
}

abstract mixin class $TripVehicleCopyWith<$Res>  {
  factory $TripVehicleCopyWith(TripVehicle value, $Res Function(TripVehicle) _then) = _$TripVehicleCopyWithImpl;
@useResult
$Res call({
@NullableIntFromJson() int? id, String? brand, String? model, String? plate,@NullableIntFromJson() int? seatsCount
});
}
class _$TripVehicleCopyWithImpl<$Res>
    implements $TripVehicleCopyWith<$Res> {
  _$TripVehicleCopyWithImpl(this._self, this._then);

  final TripVehicle _self;
  final $Res Function(TripVehicle) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? brand = freezed,Object? model = freezed,Object? plate = freezed,Object? seatsCount = freezed,}) {
  return _then(TripVehicle(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,plate: freezed == plate ? _self.plate : plate // ignore: cast_nullable_to_non_nullable
as String?,seatsCount: freezed == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

extension TripVehiclePatterns on TripVehicle {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripVehicle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripVehicle() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripVehicle value)  $default,){
final _that = this;
switch (_that) {
case _TripVehicle():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripVehicle value)?  $default,){
final _that = this;
switch (_that) {
case _TripVehicle() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@NullableIntFromJson()  int? id,  String? brand,  String? model,  String? plate, @NullableIntFromJson()  int? seatsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripVehicle() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.plate,_that.seatsCount);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@NullableIntFromJson()  int? id,  String? brand,  String? model,  String? plate, @NullableIntFromJson()  int? seatsCount)  $default,) {final _that = this;
switch (_that) {
case _TripVehicle():
return $default(_that.id,_that.brand,_that.model,_that.plate,_that.seatsCount);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@NullableIntFromJson()  int? id,  String? brand,  String? model,  String? plate, @NullableIntFromJson()  int? seatsCount)?  $default,) {final _that = this;
switch (_that) {
case _TripVehicle() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.plate,_that.seatsCount);case _:
  return null;
}
}
}

@JsonSerializable()

class _TripVehicle implements TripVehicle {
  const _TripVehicle({@NullableIntFromJson() this.id, this.brand, this.model, this.plate, @NullableIntFromJson() this.seatsCount});
  factory _TripVehicle.fromJson(Map<String, dynamic> json) => _$TripVehicleFromJson(json);

@override@NullableIntFromJson() final  int? id;
@override final  String? brand;
@override final  String? model;
@override final  String? plate;
@override@NullableIntFromJson() final  int? seatsCount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripVehicleCopyWith<_TripVehicle> get copyWith => __$TripVehicleCopyWithImpl<_TripVehicle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripVehicleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripVehicle&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.plate, plate) || other.plate == plate)&&(identical(other.seatsCount, seatsCount) || other.seatsCount == seatsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,brand,model,plate,seatsCount);
}

@override
String toString() {
    return 'TripVehicle(id: $id, brand: $brand, model: $model, plate: $plate, seatsCount: $seatsCount)';
}
}

abstract mixin class _$TripVehicleCopyWith<$Res> implements $TripVehicleCopyWith<$Res> {
  factory _$TripVehicleCopyWith(_TripVehicle value, $Res Function(_TripVehicle) _then) = __$TripVehicleCopyWithImpl;
@override @useResult
$Res call({
@NullableIntFromJson() int? id, String? brand, String? model, String? plate,@NullableIntFromJson() int? seatsCount
});
}
class __$TripVehicleCopyWithImpl<$Res>
    implements _$TripVehicleCopyWith<$Res> {
  __$TripVehicleCopyWithImpl(this._self, this._then);

  final _TripVehicle _self;
  final $Res Function(_TripVehicle) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? brand = freezed,Object? model = freezed,Object? plate = freezed,Object? seatsCount = freezed,}) {
  return _then(_TripVehicle(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,plate: freezed == plate ? _self.plate : plate // ignore: cast_nullable_to_non_nullable
as String?,seatsCount: freezed == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

mixin _$StatsPoint {
 String get date;@IntFromJson() int get earnings;@IntFromJson() int get trips;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsPointCopyWith<StatsPoint> get copyWith => _$StatsPointCopyWithImpl<StatsPoint>(this as StatsPoint, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as StatsPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsPoint&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.earnings, _this.earnings) || other.earnings == _this.earnings)&&(identical(other.trips, _this.trips) || other.trips == _this.trips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatsPoint;
  return Object.hash(runtimeType,_this.date,_this.earnings,_this.trips);
}

@override
String toString() {
  final _this = this as StatsPoint;
  return 'StatsPoint(date: ${_this.date}, earnings: ${_this.earnings}, trips: ${_this.trips})';
}
}

abstract mixin class $StatsPointCopyWith<$Res>  {
  factory $StatsPointCopyWith(StatsPoint value, $Res Function(StatsPoint) _then) = _$StatsPointCopyWithImpl;
@useResult
$Res call({
 String date,@IntFromJson() int earnings,@IntFromJson() int trips
});
}
class _$StatsPointCopyWithImpl<$Res>
    implements $StatsPointCopyWith<$Res> {
  _$StatsPointCopyWithImpl(this._self, this._then);

  final StatsPoint _self;
  final $Res Function(StatsPoint) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? earnings = null,Object? trips = null,}) {
  return _then(StatsPoint(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,earnings: null == earnings ? _self.earnings : earnings // ignore: cast_nullable_to_non_nullable
as int,trips: null == trips ? _self.trips : trips // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

extension StatsPointPatterns on StatsPoint {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsPoint() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsPoint value)  $default,){
final _that = this;
switch (_that) {
case _StatsPoint():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsPoint value)?  $default,){
final _that = this;
switch (_that) {
case _StatsPoint() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date, @IntFromJson()  int earnings, @IntFromJson()  int trips)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsPoint() when $default != null:
return $default(_that.date,_that.earnings,_that.trips);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date, @IntFromJson()  int earnings, @IntFromJson()  int trips)  $default,) {final _that = this;
switch (_that) {
case _StatsPoint():
return $default(_that.date,_that.earnings,_that.trips);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date, @IntFromJson()  int earnings, @IntFromJson()  int trips)?  $default,) {final _that = this;
switch (_that) {
case _StatsPoint() when $default != null:
return $default(_that.date,_that.earnings,_that.trips);case _:
  return null;
}
}
}

@JsonSerializable()

class _StatsPoint implements StatsPoint {
  const _StatsPoint({required this.date, @IntFromJson() this.earnings = 0, @IntFromJson() this.trips = 0});
  factory _StatsPoint.fromJson(Map<String, dynamic> json) => _$StatsPointFromJson(json);

@override final  String date;
@override@JsonKey()@IntFromJson() final  int earnings;
@override@JsonKey()@IntFromJson() final  int trips;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsPointCopyWith<_StatsPoint> get copyWith => __$StatsPointCopyWithImpl<_StatsPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsPoint&&(identical(other.date, date) || other.date == date)&&(identical(other.earnings, earnings) || other.earnings == earnings)&&(identical(other.trips, trips) || other.trips == trips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,earnings,trips);
}

@override
String toString() {
    return 'StatsPoint(date: $date, earnings: $earnings, trips: $trips)';
}
}

abstract mixin class _$StatsPointCopyWith<$Res> implements $StatsPointCopyWith<$Res> {
  factory _$StatsPointCopyWith(_StatsPoint value, $Res Function(_StatsPoint) _then) = __$StatsPointCopyWithImpl;
@override @useResult
$Res call({
 String date,@IntFromJson() int earnings,@IntFromJson() int trips
});
}
class __$StatsPointCopyWithImpl<$Res>
    implements _$StatsPointCopyWith<$Res> {
  __$StatsPointCopyWithImpl(this._self, this._then);

  final _StatsPoint _self;
  final $Res Function(_StatsPoint) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? earnings = null,Object? trips = null,}) {
  return _then(_StatsPoint(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,earnings: null == earnings ? _self.earnings : earnings // ignore: cast_nullable_to_non_nullable
as int,trips: null == trips ? _self.trips : trips // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

mixin _$CaptainStats {
 String get period; String? get from; String? get to;@IntFromJson() int get tripsTotal;@IntFromJson() int get tripsCompleted;@IntFromJson() int get tripsCancelled;@IntFromJson() int get earningsNet;@IntFromJson() int get commissionTotal;@IntFromJson() int get mailTotal;@IntFromJson() int get mailEarnings; List<StatsPoint> get series;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptainStatsCopyWith<CaptainStats> get copyWith => _$CaptainStatsCopyWithImpl<CaptainStats>(this as CaptainStats, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as CaptainStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptainStats&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.tripsTotal, _this.tripsTotal) || other.tripsTotal == _this.tripsTotal)&&(identical(other.tripsCompleted, _this.tripsCompleted) || other.tripsCompleted == _this.tripsCompleted)&&(identical(other.tripsCancelled, _this.tripsCancelled) || other.tripsCancelled == _this.tripsCancelled)&&(identical(other.earningsNet, _this.earningsNet) || other.earningsNet == _this.earningsNet)&&(identical(other.commissionTotal, _this.commissionTotal) || other.commissionTotal == _this.commissionTotal)&&(identical(other.mailTotal, _this.mailTotal) || other.mailTotal == _this.mailTotal)&&(identical(other.mailEarnings, _this.mailEarnings) || other.mailEarnings == _this.mailEarnings)&&const DeepCollectionEquality().equals(other.series, _this.series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CaptainStats;
  return Object.hash(runtimeType,_this.period,_this.from,_this.to,_this.tripsTotal,_this.tripsCompleted,_this.tripsCancelled,_this.earningsNet,_this.commissionTotal,_this.mailTotal,_this.mailEarnings,const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as CaptainStats;
  return 'CaptainStats(period: ${_this.period}, from: ${_this.from}, to: ${_this.to}, tripsTotal: ${_this.tripsTotal}, tripsCompleted: ${_this.tripsCompleted}, tripsCancelled: ${_this.tripsCancelled}, earningsNet: ${_this.earningsNet}, commissionTotal: ${_this.commissionTotal}, mailTotal: ${_this.mailTotal}, mailEarnings: ${_this.mailEarnings}, series: ${_this.series})';
}
}

abstract mixin class $CaptainStatsCopyWith<$Res>  {
  factory $CaptainStatsCopyWith(CaptainStats value, $Res Function(CaptainStats) _then) = _$CaptainStatsCopyWithImpl;
@useResult
$Res call({
 String period, String? from, String? to,@IntFromJson() int tripsTotal,@IntFromJson() int tripsCompleted,@IntFromJson() int tripsCancelled,@IntFromJson() int earningsNet,@IntFromJson() int commissionTotal,@IntFromJson() int mailTotal,@IntFromJson() int mailEarnings, List<StatsPoint> series
});
}
class _$CaptainStatsCopyWithImpl<$Res>
    implements $CaptainStatsCopyWith<$Res> {
  _$CaptainStatsCopyWithImpl(this._self, this._then);

  final CaptainStats _self;
  final $Res Function(CaptainStats) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? from = freezed,Object? to = freezed,Object? tripsTotal = null,Object? tripsCompleted = null,Object? tripsCancelled = null,Object? earningsNet = null,Object? commissionTotal = null,Object? mailTotal = null,Object? mailEarnings = null,Object? series = null,}) {
  return _then(CaptainStats(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,tripsTotal: null == tripsTotal ? _self.tripsTotal : tripsTotal // ignore: cast_nullable_to_non_nullable
as int,tripsCompleted: null == tripsCompleted ? _self.tripsCompleted : tripsCompleted // ignore: cast_nullable_to_non_nullable
as int,tripsCancelled: null == tripsCancelled ? _self.tripsCancelled : tripsCancelled // ignore: cast_nullable_to_non_nullable
as int,earningsNet: null == earningsNet ? _self.earningsNet : earningsNet // ignore: cast_nullable_to_non_nullable
as int,commissionTotal: null == commissionTotal ? _self.commissionTotal : commissionTotal // ignore: cast_nullable_to_non_nullable
as int,mailTotal: null == mailTotal ? _self.mailTotal : mailTotal // ignore: cast_nullable_to_non_nullable
as int,mailEarnings: null == mailEarnings ? _self.mailEarnings : mailEarnings // ignore: cast_nullable_to_non_nullable
as int,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<StatsPoint>,
  ));
}
}

extension CaptainStatsPatterns on CaptainStats {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptainStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptainStats() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptainStats value)  $default,){
final _that = this;
switch (_that) {
case _CaptainStats():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptainStats value)?  $default,){
final _that = this;
switch (_that) {
case _CaptainStats() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String period,  String? from,  String? to, @IntFromJson()  int tripsTotal, @IntFromJson()  int tripsCompleted, @IntFromJson()  int tripsCancelled, @IntFromJson()  int earningsNet, @IntFromJson()  int commissionTotal, @IntFromJson()  int mailTotal, @IntFromJson()  int mailEarnings,  List<StatsPoint> series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptainStats() when $default != null:
return $default(_that.period,_that.from,_that.to,_that.tripsTotal,_that.tripsCompleted,_that.tripsCancelled,_that.earningsNet,_that.commissionTotal,_that.mailTotal,_that.mailEarnings,_that.series);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String period,  String? from,  String? to, @IntFromJson()  int tripsTotal, @IntFromJson()  int tripsCompleted, @IntFromJson()  int tripsCancelled, @IntFromJson()  int earningsNet, @IntFromJson()  int commissionTotal, @IntFromJson()  int mailTotal, @IntFromJson()  int mailEarnings,  List<StatsPoint> series)  $default,) {final _that = this;
switch (_that) {
case _CaptainStats():
return $default(_that.period,_that.from,_that.to,_that.tripsTotal,_that.tripsCompleted,_that.tripsCancelled,_that.earningsNet,_that.commissionTotal,_that.mailTotal,_that.mailEarnings,_that.series);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String period,  String? from,  String? to, @IntFromJson()  int tripsTotal, @IntFromJson()  int tripsCompleted, @IntFromJson()  int tripsCancelled, @IntFromJson()  int earningsNet, @IntFromJson()  int commissionTotal, @IntFromJson()  int mailTotal, @IntFromJson()  int mailEarnings,  List<StatsPoint> series)?  $default,) {final _that = this;
switch (_that) {
case _CaptainStats() when $default != null:
return $default(_that.period,_that.from,_that.to,_that.tripsTotal,_that.tripsCompleted,_that.tripsCancelled,_that.earningsNet,_that.commissionTotal,_that.mailTotal,_that.mailEarnings,_that.series);case _:
  return null;
}
}
}

@JsonSerializable()

class _CaptainStats extends CaptainStats {
  const _CaptainStats({this.period = 'week', this.from, this.to, @IntFromJson() this.tripsTotal = 0, @IntFromJson() this.tripsCompleted = 0, @IntFromJson() this.tripsCancelled = 0, @IntFromJson() this.earningsNet = 0, @IntFromJson() this.commissionTotal = 0, @IntFromJson() this.mailTotal = 0, @IntFromJson() this.mailEarnings = 0,  List<StatsPoint> series = const <StatsPoint>[]}): _series = series,super._();
  factory _CaptainStats.fromJson(Map<String, dynamic> json) => _$CaptainStatsFromJson(json);

@override@JsonKey() final  String period;
@override final  String? from;
@override final  String? to;
@override@JsonKey()@IntFromJson() final  int tripsTotal;
@override@JsonKey()@IntFromJson() final  int tripsCompleted;
@override@JsonKey()@IntFromJson() final  int tripsCancelled;
@override@JsonKey()@IntFromJson() final  int earningsNet;
@override@JsonKey()@IntFromJson() final  int commissionTotal;
@override@JsonKey()@IntFromJson() final  int mailTotal;
@override@JsonKey()@IntFromJson() final  int mailEarnings;
 final  List<StatsPoint> _series;
@override@JsonKey() List<StatsPoint> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptainStatsCopyWith<_CaptainStats> get copyWith => __$CaptainStatsCopyWithImpl<_CaptainStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptainStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptainStats&&(identical(other.period, period) || other.period == period)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.tripsTotal, tripsTotal) || other.tripsTotal == tripsTotal)&&(identical(other.tripsCompleted, tripsCompleted) || other.tripsCompleted == tripsCompleted)&&(identical(other.tripsCancelled, tripsCancelled) || other.tripsCancelled == tripsCancelled)&&(identical(other.earningsNet, earningsNet) || other.earningsNet == earningsNet)&&(identical(other.commissionTotal, commissionTotal) || other.commissionTotal == commissionTotal)&&(identical(other.mailTotal, mailTotal) || other.mailTotal == mailTotal)&&(identical(other.mailEarnings, mailEarnings) || other.mailEarnings == mailEarnings)&&const DeepCollectionEquality().equals(other.series, _series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,period,from,to,tripsTotal,tripsCompleted,tripsCancelled,earningsNet,commissionTotal,mailTotal,mailEarnings,const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'CaptainStats(period: $period, from: $from, to: $to, tripsTotal: $tripsTotal, tripsCompleted: $tripsCompleted, tripsCancelled: $tripsCancelled, earningsNet: $earningsNet, commissionTotal: $commissionTotal, mailTotal: $mailTotal, mailEarnings: $mailEarnings, series: $series)';
}
}

abstract mixin class _$CaptainStatsCopyWith<$Res> implements $CaptainStatsCopyWith<$Res> {
  factory _$CaptainStatsCopyWith(_CaptainStats value, $Res Function(_CaptainStats) _then) = __$CaptainStatsCopyWithImpl;
@override @useResult
$Res call({
 String period, String? from, String? to,@IntFromJson() int tripsTotal,@IntFromJson() int tripsCompleted,@IntFromJson() int tripsCancelled,@IntFromJson() int earningsNet,@IntFromJson() int commissionTotal,@IntFromJson() int mailTotal,@IntFromJson() int mailEarnings, List<StatsPoint> series
});
}
class __$CaptainStatsCopyWithImpl<$Res>
    implements _$CaptainStatsCopyWith<$Res> {
  __$CaptainStatsCopyWithImpl(this._self, this._then);

  final _CaptainStats _self;
  final $Res Function(_CaptainStats) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? from = freezed,Object? to = freezed,Object? tripsTotal = null,Object? tripsCompleted = null,Object? tripsCancelled = null,Object? earningsNet = null,Object? commissionTotal = null,Object? mailTotal = null,Object? mailEarnings = null,Object? series = null,}) {
  return _then(_CaptainStats(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,tripsTotal: null == tripsTotal ? _self.tripsTotal : tripsTotal // ignore: cast_nullable_to_non_nullable
as int,tripsCompleted: null == tripsCompleted ? _self.tripsCompleted : tripsCompleted // ignore: cast_nullable_to_non_nullable
as int,tripsCancelled: null == tripsCancelled ? _self.tripsCancelled : tripsCancelled // ignore: cast_nullable_to_non_nullable
as int,earningsNet: null == earningsNet ? _self.earningsNet : earningsNet // ignore: cast_nullable_to_non_nullable
as int,commissionTotal: null == commissionTotal ? _self.commissionTotal : commissionTotal // ignore: cast_nullable_to_non_nullable
as int,mailTotal: null == mailTotal ? _self.mailTotal : mailTotal // ignore: cast_nullable_to_non_nullable
as int,mailEarnings: null == mailEarnings ? _self.mailEarnings : mailEarnings // ignore: cast_nullable_to_non_nullable
as int,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<StatsPoint>,
  ));
}
}

mixin _$Vehicle {
@IntFromJson() int get id; String get brand; String get model;@NullableIntFromJson() int? get year; String? get color; String get plateNumber; String? get chassisNumber;@IntFromJson() int get vehicleTypeId;
 VehicleTypeRef? get vehicleType;@NullableIntFromJson() int? get seatsCount;@JsonKey(unknownEnumValue: ApprovalStatus.unknown) ApprovalStatus get status; String? get adminNotes; String? get vehicleImage; String? get registrationImage; List<String> get registrationImages; String? get insuranceImage; String? get insuranceExpiry;@BoolFromJson() bool get isActive;@BoolFromJson() bool get isDefault;
 List<String> get services;
 Map<String, String?> get fieldValues;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleCopyWith<Vehicle> get copyWith => _$VehicleCopyWithImpl<Vehicle>(this as Vehicle, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as Vehicle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Vehicle&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.plateNumber, _this.plateNumber) || other.plateNumber == _this.plateNumber)&&(identical(other.chassisNumber, _this.chassisNumber) || other.chassisNumber == _this.chassisNumber)&&(identical(other.vehicleTypeId, _this.vehicleTypeId) || other.vehicleTypeId == _this.vehicleTypeId)&&(identical(other.vehicleType, _this.vehicleType) || other.vehicleType == _this.vehicleType)&&(identical(other.seatsCount, _this.seatsCount) || other.seatsCount == _this.seatsCount)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.adminNotes, _this.adminNotes) || other.adminNotes == _this.adminNotes)&&(identical(other.vehicleImage, _this.vehicleImage) || other.vehicleImage == _this.vehicleImage)&&(identical(other.registrationImage, _this.registrationImage) || other.registrationImage == _this.registrationImage)&&const DeepCollectionEquality().equals(other.registrationImages, _this.registrationImages)&&(identical(other.insuranceImage, _this.insuranceImage) || other.insuranceImage == _this.insuranceImage)&&(identical(other.insuranceExpiry, _this.insuranceExpiry) || other.insuranceExpiry == _this.insuranceExpiry)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault)&&const DeepCollectionEquality().equals(other.services, _this.services)&&const DeepCollectionEquality().equals(other.fieldValues, _this.fieldValues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Vehicle;
  return Object.hashAll([runtimeType,_this.id,_this.brand,_this.model,_this.year,_this.color,_this.plateNumber,_this.chassisNumber,_this.vehicleTypeId,_this.vehicleType,_this.seatsCount,_this.status,_this.adminNotes,_this.vehicleImage,_this.registrationImage,const DeepCollectionEquality().hash(_this.registrationImages),_this.insuranceImage,_this.insuranceExpiry,_this.isActive,_this.isDefault,const DeepCollectionEquality().hash(_this.services),const DeepCollectionEquality().hash(_this.fieldValues)]);
}

@override
String toString() {
  final _this = this as Vehicle;
  return 'Vehicle(id: ${_this.id}, brand: ${_this.brand}, model: ${_this.model}, year: ${_this.year}, color: ${_this.color}, plateNumber: ${_this.plateNumber}, chassisNumber: ${_this.chassisNumber}, vehicleTypeId: ${_this.vehicleTypeId}, vehicleType: ${_this.vehicleType}, seatsCount: ${_this.seatsCount}, status: ${_this.status}, adminNotes: ${_this.adminNotes}, vehicleImage: ${_this.vehicleImage}, registrationImage: ${_this.registrationImage}, registrationImages: ${_this.registrationImages}, insuranceImage: ${_this.insuranceImage}, insuranceExpiry: ${_this.insuranceExpiry}, isActive: ${_this.isActive}, isDefault: ${_this.isDefault}, services: ${_this.services}, fieldValues: ${_this.fieldValues})';
}
}

abstract mixin class $VehicleCopyWith<$Res>  {
  factory $VehicleCopyWith(Vehicle value, $Res Function(Vehicle) _then) = _$VehicleCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String brand, String model,@NullableIntFromJson() int? year, String? color, String plateNumber, String? chassisNumber,@IntFromJson() int vehicleTypeId, VehicleTypeRef? vehicleType,@NullableIntFromJson() int? seatsCount,@JsonKey(unknownEnumValue: ApprovalStatus.unknown) ApprovalStatus status, String? adminNotes, String? vehicleImage, String? registrationImage, List<String> registrationImages, String? insuranceImage, String? insuranceExpiry,@BoolFromJson() bool isActive,@BoolFromJson() bool isDefault, List<String> services, Map<String, String?> fieldValues
});

$VehicleTypeRefCopyWith<$Res>? get vehicleType;
}
class _$VehicleCopyWithImpl<$Res>
    implements $VehicleCopyWith<$Res> {
  _$VehicleCopyWithImpl(this._self, this._then);

  final Vehicle _self;
  final $Res Function(Vehicle) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brand = null,Object? model = null,Object? year = freezed,Object? color = freezed,Object? plateNumber = null,Object? chassisNumber = freezed,Object? vehicleTypeId = null,Object? vehicleType = freezed,Object? seatsCount = freezed,Object? status = null,Object? adminNotes = freezed,Object? vehicleImage = freezed,Object? registrationImage = freezed,Object? registrationImages = null,Object? insuranceImage = freezed,Object? insuranceExpiry = freezed,Object? isActive = null,Object? isDefault = null,Object? services = null,Object? fieldValues = null,}) {
  return _then(Vehicle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,plateNumber: null == plateNumber ? _self.plateNumber : plateNumber // ignore: cast_nullable_to_non_nullable
as String,chassisNumber: freezed == chassisNumber ? _self.chassisNumber : chassisNumber // ignore: cast_nullable_to_non_nullable
as String?,vehicleTypeId: null == vehicleTypeId ? _self.vehicleTypeId : vehicleTypeId // ignore: cast_nullable_to_non_nullable
as int,vehicleType: freezed == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as VehicleTypeRef?,seatsCount: freezed == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApprovalStatus,adminNotes: freezed == adminNotes ? _self.adminNotes : adminNotes // ignore: cast_nullable_to_non_nullable
as String?,vehicleImage: freezed == vehicleImage ? _self.vehicleImage : vehicleImage // ignore: cast_nullable_to_non_nullable
as String?,registrationImage: freezed == registrationImage ? _self.registrationImage : registrationImage // ignore: cast_nullable_to_non_nullable
as String?,registrationImages: null == registrationImages ? _self.registrationImages : registrationImages // ignore: cast_nullable_to_non_nullable
as List<String>,insuranceImage: freezed == insuranceImage ? _self.insuranceImage : insuranceImage // ignore: cast_nullable_to_non_nullable
as String?,insuranceExpiry: freezed == insuranceExpiry ? _self.insuranceExpiry : insuranceExpiry // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<String>,fieldValues: null == fieldValues ? _self.fieldValues : fieldValues // ignore: cast_nullable_to_non_nullable
as Map<String, String?>,
  ));
}
@override
@pragma('vm:prefer-inline')
$VehicleTypeRefCopyWith<$Res>? get vehicleType {
    if (_self.vehicleType == null) {
    return null;
  }

  return $VehicleTypeRefCopyWith<$Res>(_self.vehicleType!, (value) {
    return _then(_self.copyWith(vehicleType: value));
  });
}
}

extension VehiclePatterns on Vehicle {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Vehicle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Vehicle() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Vehicle value)  $default,){
final _that = this;
switch (_that) {
case _Vehicle():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Vehicle value)?  $default,){
final _that = this;
switch (_that) {
case _Vehicle() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String brand,  String model, @NullableIntFromJson()  int? year,  String? color,  String plateNumber,  String? chassisNumber, @IntFromJson()  int vehicleTypeId,  VehicleTypeRef? vehicleType, @NullableIntFromJson()  int? seatsCount, @JsonKey(unknownEnumValue: ApprovalStatus.unknown)  ApprovalStatus status,  String? adminNotes,  String? vehicleImage,  String? registrationImage,  List<String> registrationImages,  String? insuranceImage,  String? insuranceExpiry, @BoolFromJson()  bool isActive, @BoolFromJson()  bool isDefault,  List<String> services,  Map<String, String?> fieldValues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Vehicle() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.year,_that.color,_that.plateNumber,_that.chassisNumber,_that.vehicleTypeId,_that.vehicleType,_that.seatsCount,_that.status,_that.adminNotes,_that.vehicleImage,_that.registrationImage,_that.registrationImages,_that.insuranceImage,_that.insuranceExpiry,_that.isActive,_that.isDefault,_that.services,_that.fieldValues);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String brand,  String model, @NullableIntFromJson()  int? year,  String? color,  String plateNumber,  String? chassisNumber, @IntFromJson()  int vehicleTypeId,  VehicleTypeRef? vehicleType, @NullableIntFromJson()  int? seatsCount, @JsonKey(unknownEnumValue: ApprovalStatus.unknown)  ApprovalStatus status,  String? adminNotes,  String? vehicleImage,  String? registrationImage,  List<String> registrationImages,  String? insuranceImage,  String? insuranceExpiry, @BoolFromJson()  bool isActive, @BoolFromJson()  bool isDefault,  List<String> services,  Map<String, String?> fieldValues)  $default,) {final _that = this;
switch (_that) {
case _Vehicle():
return $default(_that.id,_that.brand,_that.model,_that.year,_that.color,_that.plateNumber,_that.chassisNumber,_that.vehicleTypeId,_that.vehicleType,_that.seatsCount,_that.status,_that.adminNotes,_that.vehicleImage,_that.registrationImage,_that.registrationImages,_that.insuranceImage,_that.insuranceExpiry,_that.isActive,_that.isDefault,_that.services,_that.fieldValues);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String brand,  String model, @NullableIntFromJson()  int? year,  String? color,  String plateNumber,  String? chassisNumber, @IntFromJson()  int vehicleTypeId,  VehicleTypeRef? vehicleType, @NullableIntFromJson()  int? seatsCount, @JsonKey(unknownEnumValue: ApprovalStatus.unknown)  ApprovalStatus status,  String? adminNotes,  String? vehicleImage,  String? registrationImage,  List<String> registrationImages,  String? insuranceImage,  String? insuranceExpiry, @BoolFromJson()  bool isActive, @BoolFromJson()  bool isDefault,  List<String> services,  Map<String, String?> fieldValues)?  $default,) {final _that = this;
switch (_that) {
case _Vehicle() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.year,_that.color,_that.plateNumber,_that.chassisNumber,_that.vehicleTypeId,_that.vehicleType,_that.seatsCount,_that.status,_that.adminNotes,_that.vehicleImage,_that.registrationImage,_that.registrationImages,_that.insuranceImage,_that.insuranceExpiry,_that.isActive,_that.isDefault,_that.services,_that.fieldValues);case _:
  return null;
}
}
}

@JsonSerializable()

class _Vehicle extends Vehicle {
  const _Vehicle({@IntFromJson() required this.id, required this.brand, required this.model, @NullableIntFromJson() this.year, this.color, required this.plateNumber, this.chassisNumber, @IntFromJson() required this.vehicleTypeId, this.vehicleType, @NullableIntFromJson() this.seatsCount, @JsonKey(unknownEnumValue: ApprovalStatus.unknown) this.status = ApprovalStatus.pending, this.adminNotes, this.vehicleImage, this.registrationImage,  List<String> registrationImages = const <String>[], this.insuranceImage, this.insuranceExpiry, @BoolFromJson() this.isActive = true, @BoolFromJson() this.isDefault = false,  List<String> services = const <String>['full_car', 'seats', 'mail'],  Map<String, String?> fieldValues = const <String, String?>{}}): _registrationImages = registrationImages,_services = services,_fieldValues = fieldValues,super._();
  factory _Vehicle.fromJson(Map<String, dynamic> json) => _$VehicleFromJson(json);

@override@IntFromJson() final  int id;
@override final  String brand;
@override final  String model;
@override@NullableIntFromJson() final  int? year;
@override final  String? color;
@override final  String plateNumber;
@override final  String? chassisNumber;
@override@IntFromJson() final  int vehicleTypeId;
@override final  VehicleTypeRef? vehicleType;
@override@NullableIntFromJson() final  int? seatsCount;
@override@JsonKey(unknownEnumValue: ApprovalStatus.unknown) final  ApprovalStatus status;
@override final  String? adminNotes;
@override final  String? vehicleImage;
@override final  String? registrationImage;
 final  List<String> _registrationImages;
@override@JsonKey() List<String> get registrationImages {
  if (_registrationImages is EqualUnmodifiableListView) return _registrationImages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_registrationImages);
}

@override final  String? insuranceImage;
@override final  String? insuranceExpiry;
@override@JsonKey()@BoolFromJson() final  bool isActive;
@override@JsonKey()@BoolFromJson() final  bool isDefault;
 final  List<String> _services;
@override@JsonKey() List<String> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}

 final  Map<String, String?> _fieldValues;
@override@JsonKey() Map<String, String?> get fieldValues {
  if (_fieldValues is EqualUnmodifiableMapView) return _fieldValues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fieldValues);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleCopyWith<_Vehicle> get copyWith => __$VehicleCopyWithImpl<_Vehicle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Vehicle&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.year, year) || other.year == year)&&(identical(other.color, color) || other.color == color)&&(identical(other.plateNumber, plateNumber) || other.plateNumber == plateNumber)&&(identical(other.chassisNumber, chassisNumber) || other.chassisNumber == chassisNumber)&&(identical(other.vehicleTypeId, vehicleTypeId) || other.vehicleTypeId == vehicleTypeId)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&(identical(other.seatsCount, seatsCount) || other.seatsCount == seatsCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.adminNotes, adminNotes) || other.adminNotes == adminNotes)&&(identical(other.vehicleImage, vehicleImage) || other.vehicleImage == vehicleImage)&&(identical(other.registrationImage, registrationImage) || other.registrationImage == registrationImage)&&const DeepCollectionEquality().equals(other.registrationImages, _registrationImages)&&(identical(other.insuranceImage, insuranceImage) || other.insuranceImage == insuranceImage)&&(identical(other.insuranceExpiry, insuranceExpiry) || other.insuranceExpiry == insuranceExpiry)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&const DeepCollectionEquality().equals(other.services, _services)&&const DeepCollectionEquality().equals(other.fieldValues, _fieldValues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,brand,model,year,color,plateNumber,chassisNumber,vehicleTypeId,vehicleType,seatsCount,status,adminNotes,vehicleImage,registrationImage,const DeepCollectionEquality().hash(_registrationImages),insuranceImage,insuranceExpiry,isActive,isDefault,const DeepCollectionEquality().hash(_services),const DeepCollectionEquality().hash(_fieldValues)]);
}

@override
String toString() {
    return 'Vehicle(id: $id, brand: $brand, model: $model, year: $year, color: $color, plateNumber: $plateNumber, chassisNumber: $chassisNumber, vehicleTypeId: $vehicleTypeId, vehicleType: $vehicleType, seatsCount: $seatsCount, status: $status, adminNotes: $adminNotes, vehicleImage: $vehicleImage, registrationImage: $registrationImage, registrationImages: $registrationImages, insuranceImage: $insuranceImage, insuranceExpiry: $insuranceExpiry, isActive: $isActive, isDefault: $isDefault, services: $services, fieldValues: $fieldValues)';
}
}

abstract mixin class _$VehicleCopyWith<$Res> implements $VehicleCopyWith<$Res> {
  factory _$VehicleCopyWith(_Vehicle value, $Res Function(_Vehicle) _then) = __$VehicleCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String brand, String model,@NullableIntFromJson() int? year, String? color, String plateNumber, String? chassisNumber,@IntFromJson() int vehicleTypeId, VehicleTypeRef? vehicleType,@NullableIntFromJson() int? seatsCount,@JsonKey(unknownEnumValue: ApprovalStatus.unknown) ApprovalStatus status, String? adminNotes, String? vehicleImage, String? registrationImage, List<String> registrationImages, String? insuranceImage, String? insuranceExpiry,@BoolFromJson() bool isActive,@BoolFromJson() bool isDefault, List<String> services, Map<String, String?> fieldValues
});

@override $VehicleTypeRefCopyWith<$Res>? get vehicleType;
}
class __$VehicleCopyWithImpl<$Res>
    implements _$VehicleCopyWith<$Res> {
  __$VehicleCopyWithImpl(this._self, this._then);

  final _Vehicle _self;
  final $Res Function(_Vehicle) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brand = null,Object? model = null,Object? year = freezed,Object? color = freezed,Object? plateNumber = null,Object? chassisNumber = freezed,Object? vehicleTypeId = null,Object? vehicleType = freezed,Object? seatsCount = freezed,Object? status = null,Object? adminNotes = freezed,Object? vehicleImage = freezed,Object? registrationImage = freezed,Object? registrationImages = null,Object? insuranceImage = freezed,Object? insuranceExpiry = freezed,Object? isActive = null,Object? isDefault = null,Object? services = null,Object? fieldValues = null,}) {
  return _then(_Vehicle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,plateNumber: null == plateNumber ? _self.plateNumber : plateNumber // ignore: cast_nullable_to_non_nullable
as String,chassisNumber: freezed == chassisNumber ? _self.chassisNumber : chassisNumber // ignore: cast_nullable_to_non_nullable
as String?,vehicleTypeId: null == vehicleTypeId ? _self.vehicleTypeId : vehicleTypeId // ignore: cast_nullable_to_non_nullable
as int,vehicleType: freezed == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as VehicleTypeRef?,seatsCount: freezed == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApprovalStatus,adminNotes: freezed == adminNotes ? _self.adminNotes : adminNotes // ignore: cast_nullable_to_non_nullable
as String?,vehicleImage: freezed == vehicleImage ? _self.vehicleImage : vehicleImage // ignore: cast_nullable_to_non_nullable
as String?,registrationImage: freezed == registrationImage ? _self.registrationImage : registrationImage // ignore: cast_nullable_to_non_nullable
as String?,registrationImages: null == registrationImages ? _self._registrationImages : registrationImages // ignore: cast_nullable_to_non_nullable
as List<String>,insuranceImage: freezed == insuranceImage ? _self.insuranceImage : insuranceImage // ignore: cast_nullable_to_non_nullable
as String?,insuranceExpiry: freezed == insuranceExpiry ? _self.insuranceExpiry : insuranceExpiry // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,services: null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<String>,fieldValues: null == fieldValues ? _self._fieldValues : fieldValues // ignore: cast_nullable_to_non_nullable
as Map<String, String?>,
  ));
}

@override
@pragma('vm:prefer-inline')
$VehicleTypeRefCopyWith<$Res>? get vehicleType {
    if (_self.vehicleType == null) {
    return null;
  }

  return $VehicleTypeRefCopyWith<$Res>(_self.vehicleType!, (value) {
    return _then(_self.copyWith(vehicleType: value));
  });
}
}

// dart format on
