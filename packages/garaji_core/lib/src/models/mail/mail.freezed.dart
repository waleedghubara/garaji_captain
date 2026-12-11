// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mail.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$MailQuote {
@IntFromJson() int get price; GovernorateRef? get fromGovernorate; GovernorateRef? get toGovernorate;@NullableNumFromJson() double? get distanceKm;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MailQuoteCopyWith<MailQuote> get copyWith => _$MailQuoteCopyWithImpl<MailQuote>(this as MailQuote, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as MailQuote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MailQuote&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.fromGovernorate, _this.fromGovernorate) || other.fromGovernorate == _this.fromGovernorate)&&(identical(other.toGovernorate, _this.toGovernorate) || other.toGovernorate == _this.toGovernorate)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MailQuote;
  return Object.hash(runtimeType,_this.price,_this.fromGovernorate,_this.toGovernorate,_this.distanceKm);
}

@override
String toString() {
  final _this = this as MailQuote;
  return 'MailQuote(price: ${_this.price}, fromGovernorate: ${_this.fromGovernorate}, toGovernorate: ${_this.toGovernorate}, distanceKm: ${_this.distanceKm})';
}
}

abstract mixin class $MailQuoteCopyWith<$Res>  {
  factory $MailQuoteCopyWith(MailQuote value, $Res Function(MailQuote) _then) = _$MailQuoteCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int price, GovernorateRef? fromGovernorate, GovernorateRef? toGovernorate,@NullableNumFromJson() double? distanceKm
});

$GovernorateRefCopyWith<$Res>? get fromGovernorate;$GovernorateRefCopyWith<$Res>? get toGovernorate;
}
class _$MailQuoteCopyWithImpl<$Res>
    implements $MailQuoteCopyWith<$Res> {
  _$MailQuoteCopyWithImpl(this._self, this._then);

  final MailQuote _self;
  final $Res Function(MailQuote) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? price = null,Object? fromGovernorate = freezed,Object? toGovernorate = freezed,Object? distanceKm = freezed,}) {
  return _then(MailQuote(
price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,fromGovernorate: freezed == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,toGovernorate: freezed == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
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

extension MailQuotePatterns on MailQuote {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MailQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MailQuote() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MailQuote value)  $default,){
final _that = this;
switch (_that) {
case _MailQuote():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MailQuote value)?  $default,){
final _that = this;
switch (_that) {
case _MailQuote() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int price,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableNumFromJson()  double? distanceKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MailQuote() when $default != null:
return $default(_that.price,_that.fromGovernorate,_that.toGovernorate,_that.distanceKm);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int price,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableNumFromJson()  double? distanceKm)  $default,) {final _that = this;
switch (_that) {
case _MailQuote():
return $default(_that.price,_that.fromGovernorate,_that.toGovernorate,_that.distanceKm);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int price,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableNumFromJson()  double? distanceKm)?  $default,) {final _that = this;
switch (_that) {
case _MailQuote() when $default != null:
return $default(_that.price,_that.fromGovernorate,_that.toGovernorate,_that.distanceKm);case _:
  return null;
}
}
}

@JsonSerializable()

class _MailQuote implements MailQuote {
  const _MailQuote({@IntFromJson() required this.price, this.fromGovernorate, this.toGovernorate, @NullableNumFromJson() this.distanceKm});
  factory _MailQuote.fromJson(Map<String, dynamic> json) => _$MailQuoteFromJson(json);

@override@IntFromJson() final  int price;
@override final  GovernorateRef? fromGovernorate;
@override final  GovernorateRef? toGovernorate;
@override@NullableNumFromJson() final  double? distanceKm;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MailQuoteCopyWith<_MailQuote> get copyWith => __$MailQuoteCopyWithImpl<_MailQuote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MailQuoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MailQuote&&(identical(other.price, price) || other.price == price)&&(identical(other.fromGovernorate, fromGovernorate) || other.fromGovernorate == fromGovernorate)&&(identical(other.toGovernorate, toGovernorate) || other.toGovernorate == toGovernorate)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,price,fromGovernorate,toGovernorate,distanceKm);
}

@override
String toString() {
    return 'MailQuote(price: $price, fromGovernorate: $fromGovernorate, toGovernorate: $toGovernorate, distanceKm: $distanceKm)';
}
}

abstract mixin class _$MailQuoteCopyWith<$Res> implements $MailQuoteCopyWith<$Res> {
  factory _$MailQuoteCopyWith(_MailQuote value, $Res Function(_MailQuote) _then) = __$MailQuoteCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int price, GovernorateRef? fromGovernorate, GovernorateRef? toGovernorate,@NullableNumFromJson() double? distanceKm
});

@override $GovernorateRefCopyWith<$Res>? get fromGovernorate;@override $GovernorateRefCopyWith<$Res>? get toGovernorate;
}
class __$MailQuoteCopyWithImpl<$Res>
    implements _$MailQuoteCopyWith<$Res> {
  __$MailQuoteCopyWithImpl(this._self, this._then);

  final _MailQuote _self;
  final $Res Function(_MailQuote) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? price = null,Object? fromGovernorate = freezed,Object? toGovernorate = freezed,Object? distanceKm = freezed,}) {
  return _then(_MailQuote(
price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,fromGovernorate: freezed == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,toGovernorate: freezed == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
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

mixin _$MailRequest {
@IntFromJson() int get id;@JsonKey(unknownEnumValue: MailStatus.unknown) MailStatus get status;@JsonKey(unknownEnumValue: MailTrackingStatus.unknown) MailTrackingStatus? get trackingStatus; RidePoint get pickup; RidePoint get dropoff; GovernorateRef? get fromGovernorate; GovernorateRef? get toGovernorate; String get mailType;@IntFromJson() int get price;@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod get paymentMethod;@JsonKey(unknownEnumValue: PaymentParty.unknown) PaymentParty get paymentParty; String get receiverName; String get receiverPhone;@NullableDateTimeIsoConverter() DateTime? get deliveryDate; String? get notes; CaptainRef? get captain; RiderRef? get rider; String? get verificationCode;@NullableIntFromJson() int? get commissionAmount;@NullableIntFromJson() int? get captainEarnings;@JsonKey(unknownEnumValue: ActorType.unknown) ActorType? get cancelledBy;@DateTimeIsoConverter() DateTime get createdAt;@NullableDateTimeIsoConverter() DateTime? get acceptedAt;@NullableDateTimeIsoConverter() DateTime? get pickedUpAt;@NullableDateTimeIsoConverter() DateTime? get deliveredAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MailRequestCopyWith<MailRequest> get copyWith => _$MailRequestCopyWithImpl<MailRequest>(this as MailRequest, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as MailRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MailRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.trackingStatus, _this.trackingStatus) || other.trackingStatus == _this.trackingStatus)&&(identical(other.pickup, _this.pickup) || other.pickup == _this.pickup)&&(identical(other.dropoff, _this.dropoff) || other.dropoff == _this.dropoff)&&(identical(other.fromGovernorate, _this.fromGovernorate) || other.fromGovernorate == _this.fromGovernorate)&&(identical(other.toGovernorate, _this.toGovernorate) || other.toGovernorate == _this.toGovernorate)&&(identical(other.mailType, _this.mailType) || other.mailType == _this.mailType)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.paymentParty, _this.paymentParty) || other.paymentParty == _this.paymentParty)&&(identical(other.receiverName, _this.receiverName) || other.receiverName == _this.receiverName)&&(identical(other.receiverPhone, _this.receiverPhone) || other.receiverPhone == _this.receiverPhone)&&(identical(other.deliveryDate, _this.deliveryDate) || other.deliveryDate == _this.deliveryDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.captain, _this.captain) || other.captain == _this.captain)&&(identical(other.rider, _this.rider) || other.rider == _this.rider)&&(identical(other.verificationCode, _this.verificationCode) || other.verificationCode == _this.verificationCode)&&(identical(other.commissionAmount, _this.commissionAmount) || other.commissionAmount == _this.commissionAmount)&&(identical(other.captainEarnings, _this.captainEarnings) || other.captainEarnings == _this.captainEarnings)&&(identical(other.cancelledBy, _this.cancelledBy) || other.cancelledBy == _this.cancelledBy)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.acceptedAt, _this.acceptedAt) || other.acceptedAt == _this.acceptedAt)&&(identical(other.pickedUpAt, _this.pickedUpAt) || other.pickedUpAt == _this.pickedUpAt)&&(identical(other.deliveredAt, _this.deliveredAt) || other.deliveredAt == _this.deliveredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MailRequest;
  return Object.hashAll([runtimeType,_this.id,_this.status,_this.trackingStatus,_this.pickup,_this.dropoff,_this.fromGovernorate,_this.toGovernorate,_this.mailType,_this.price,_this.paymentMethod,_this.paymentParty,_this.receiverName,_this.receiverPhone,_this.deliveryDate,_this.notes,_this.captain,_this.rider,_this.verificationCode,_this.commissionAmount,_this.captainEarnings,_this.cancelledBy,_this.createdAt,_this.acceptedAt,_this.pickedUpAt,_this.deliveredAt]);
}

@override
String toString() {
  final _this = this as MailRequest;
  return 'MailRequest(id: ${_this.id}, status: ${_this.status}, trackingStatus: ${_this.trackingStatus}, pickup: ${_this.pickup}, dropoff: ${_this.dropoff}, fromGovernorate: ${_this.fromGovernorate}, toGovernorate: ${_this.toGovernorate}, mailType: ${_this.mailType}, price: ${_this.price}, paymentMethod: ${_this.paymentMethod}, paymentParty: ${_this.paymentParty}, receiverName: ${_this.receiverName}, receiverPhone: ${_this.receiverPhone}, deliveryDate: ${_this.deliveryDate}, notes: ${_this.notes}, captain: ${_this.captain}, rider: ${_this.rider}, verificationCode: ${_this.verificationCode}, commissionAmount: ${_this.commissionAmount}, captainEarnings: ${_this.captainEarnings}, cancelledBy: ${_this.cancelledBy}, createdAt: ${_this.createdAt}, acceptedAt: ${_this.acceptedAt}, pickedUpAt: ${_this.pickedUpAt}, deliveredAt: ${_this.deliveredAt})';
}
}

abstract mixin class $MailRequestCopyWith<$Res>  {
  factory $MailRequestCopyWith(MailRequest value, $Res Function(MailRequest) _then) = _$MailRequestCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id,@JsonKey(unknownEnumValue: MailStatus.unknown) MailStatus status,@JsonKey(unknownEnumValue: MailTrackingStatus.unknown) MailTrackingStatus? trackingStatus, RidePoint pickup, RidePoint dropoff, GovernorateRef? fromGovernorate, GovernorateRef? toGovernorate, String mailType,@IntFromJson() int price,@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod paymentMethod,@JsonKey(unknownEnumValue: PaymentParty.unknown) PaymentParty paymentParty, String receiverName, String receiverPhone,@NullableDateTimeIsoConverter() DateTime? deliveryDate, String? notes, CaptainRef? captain, RiderRef? rider, String? verificationCode,@NullableIntFromJson() int? commissionAmount,@NullableIntFromJson() int? captainEarnings,@JsonKey(unknownEnumValue: ActorType.unknown) ActorType? cancelledBy,@DateTimeIsoConverter() DateTime createdAt,@NullableDateTimeIsoConverter() DateTime? acceptedAt,@NullableDateTimeIsoConverter() DateTime? pickedUpAt,@NullableDateTimeIsoConverter() DateTime? deliveredAt
});

$RidePointCopyWith<$Res> get pickup;$RidePointCopyWith<$Res> get dropoff;$GovernorateRefCopyWith<$Res>? get fromGovernorate;$GovernorateRefCopyWith<$Res>? get toGovernorate;$CaptainRefCopyWith<$Res>? get captain;$RiderRefCopyWith<$Res>? get rider;
}
class _$MailRequestCopyWithImpl<$Res>
    implements $MailRequestCopyWith<$Res> {
  _$MailRequestCopyWithImpl(this._self, this._then);

  final MailRequest _self;
  final $Res Function(MailRequest) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? trackingStatus = freezed,Object? pickup = null,Object? dropoff = null,Object? fromGovernorate = freezed,Object? toGovernorate = freezed,Object? mailType = null,Object? price = null,Object? paymentMethod = null,Object? paymentParty = null,Object? receiverName = null,Object? receiverPhone = null,Object? deliveryDate = freezed,Object? notes = freezed,Object? captain = freezed,Object? rider = freezed,Object? verificationCode = freezed,Object? commissionAmount = freezed,Object? captainEarnings = freezed,Object? cancelledBy = freezed,Object? createdAt = null,Object? acceptedAt = freezed,Object? pickedUpAt = freezed,Object? deliveredAt = freezed,}) {
  return _then(MailRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MailStatus,trackingStatus: freezed == trackingStatus ? _self.trackingStatus : trackingStatus // ignore: cast_nullable_to_non_nullable
as MailTrackingStatus?,pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as RidePoint,dropoff: null == dropoff ? _self.dropoff : dropoff // ignore: cast_nullable_to_non_nullable
as RidePoint,fromGovernorate: freezed == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,toGovernorate: freezed == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,mailType: null == mailType ? _self.mailType : mailType // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentParty: null == paymentParty ? _self.paymentParty : paymentParty // ignore: cast_nullable_to_non_nullable
as PaymentParty,receiverName: null == receiverName ? _self.receiverName : receiverName // ignore: cast_nullable_to_non_nullable
as String,receiverPhone: null == receiverPhone ? _self.receiverPhone : receiverPhone // ignore: cast_nullable_to_non_nullable
as String,deliveryDate: freezed == deliveryDate ? _self.deliveryDate : deliveryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,captain: freezed == captain ? _self.captain : captain // ignore: cast_nullable_to_non_nullable
as CaptainRef?,rider: freezed == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as RiderRef?,verificationCode: freezed == verificationCode ? _self.verificationCode : verificationCode // ignore: cast_nullable_to_non_nullable
as String?,commissionAmount: freezed == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int?,captainEarnings: freezed == captainEarnings ? _self.captainEarnings : captainEarnings // ignore: cast_nullable_to_non_nullable
as int?,cancelledBy: freezed == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as ActorType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pickedUpAt: freezed == pickedUpAt ? _self.pickedUpAt : pickedUpAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res> get pickup {
  return $RidePointCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res> get dropoff {
  return $RidePointCopyWith<$Res>(_self.dropoff, (value) {
    return _then(_self.copyWith(dropoff: value));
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
@override
@pragma('vm:prefer-inline')
$CaptainRefCopyWith<$Res>? get captain {
    if (_self.captain == null) {
    return null;
  }

  return $CaptainRefCopyWith<$Res>(_self.captain!, (value) {
    return _then(_self.copyWith(captain: value));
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

extension MailRequestPatterns on MailRequest {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MailRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MailRequest() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MailRequest value)  $default,){
final _that = this;
switch (_that) {
case _MailRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MailRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MailRequest() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: MailStatus.unknown)  MailStatus status, @JsonKey(unknownEnumValue: MailTrackingStatus.unknown)  MailTrackingStatus? trackingStatus,  RidePoint pickup,  RidePoint dropoff,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate,  String mailType, @IntFromJson()  int price, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod paymentMethod, @JsonKey(unknownEnumValue: PaymentParty.unknown)  PaymentParty paymentParty,  String receiverName,  String receiverPhone, @NullableDateTimeIsoConverter()  DateTime? deliveryDate,  String? notes,  CaptainRef? captain,  RiderRef? rider,  String? verificationCode, @NullableIntFromJson()  int? commissionAmount, @NullableIntFromJson()  int? captainEarnings, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType? cancelledBy, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? acceptedAt, @NullableDateTimeIsoConverter()  DateTime? pickedUpAt, @NullableDateTimeIsoConverter()  DateTime? deliveredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MailRequest() when $default != null:
return $default(_that.id,_that.status,_that.trackingStatus,_that.pickup,_that.dropoff,_that.fromGovernorate,_that.toGovernorate,_that.mailType,_that.price,_that.paymentMethod,_that.paymentParty,_that.receiverName,_that.receiverPhone,_that.deliveryDate,_that.notes,_that.captain,_that.rider,_that.verificationCode,_that.commissionAmount,_that.captainEarnings,_that.cancelledBy,_that.createdAt,_that.acceptedAt,_that.pickedUpAt,_that.deliveredAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: MailStatus.unknown)  MailStatus status, @JsonKey(unknownEnumValue: MailTrackingStatus.unknown)  MailTrackingStatus? trackingStatus,  RidePoint pickup,  RidePoint dropoff,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate,  String mailType, @IntFromJson()  int price, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod paymentMethod, @JsonKey(unknownEnumValue: PaymentParty.unknown)  PaymentParty paymentParty,  String receiverName,  String receiverPhone, @NullableDateTimeIsoConverter()  DateTime? deliveryDate,  String? notes,  CaptainRef? captain,  RiderRef? rider,  String? verificationCode, @NullableIntFromJson()  int? commissionAmount, @NullableIntFromJson()  int? captainEarnings, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType? cancelledBy, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? acceptedAt, @NullableDateTimeIsoConverter()  DateTime? pickedUpAt, @NullableDateTimeIsoConverter()  DateTime? deliveredAt)  $default,) {final _that = this;
switch (_that) {
case _MailRequest():
return $default(_that.id,_that.status,_that.trackingStatus,_that.pickup,_that.dropoff,_that.fromGovernorate,_that.toGovernorate,_that.mailType,_that.price,_that.paymentMethod,_that.paymentParty,_that.receiverName,_that.receiverPhone,_that.deliveryDate,_that.notes,_that.captain,_that.rider,_that.verificationCode,_that.commissionAmount,_that.captainEarnings,_that.cancelledBy,_that.createdAt,_that.acceptedAt,_that.pickedUpAt,_that.deliveredAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: MailStatus.unknown)  MailStatus status, @JsonKey(unknownEnumValue: MailTrackingStatus.unknown)  MailTrackingStatus? trackingStatus,  RidePoint pickup,  RidePoint dropoff,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate,  String mailType, @IntFromJson()  int price, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod paymentMethod, @JsonKey(unknownEnumValue: PaymentParty.unknown)  PaymentParty paymentParty,  String receiverName,  String receiverPhone, @NullableDateTimeIsoConverter()  DateTime? deliveryDate,  String? notes,  CaptainRef? captain,  RiderRef? rider,  String? verificationCode, @NullableIntFromJson()  int? commissionAmount, @NullableIntFromJson()  int? captainEarnings, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType? cancelledBy, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? acceptedAt, @NullableDateTimeIsoConverter()  DateTime? pickedUpAt, @NullableDateTimeIsoConverter()  DateTime? deliveredAt)?  $default,) {final _that = this;
switch (_that) {
case _MailRequest() when $default != null:
return $default(_that.id,_that.status,_that.trackingStatus,_that.pickup,_that.dropoff,_that.fromGovernorate,_that.toGovernorate,_that.mailType,_that.price,_that.paymentMethod,_that.paymentParty,_that.receiverName,_that.receiverPhone,_that.deliveryDate,_that.notes,_that.captain,_that.rider,_that.verificationCode,_that.commissionAmount,_that.captainEarnings,_that.cancelledBy,_that.createdAt,_that.acceptedAt,_that.pickedUpAt,_that.deliveredAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _MailRequest extends MailRequest {
  const _MailRequest({@IntFromJson() required this.id, @JsonKey(unknownEnumValue: MailStatus.unknown) required this.status, @JsonKey(unknownEnumValue: MailTrackingStatus.unknown) this.trackingStatus, required this.pickup, required this.dropoff, this.fromGovernorate, this.toGovernorate, this.mailType = '', @IntFromJson() required this.price, @JsonKey(unknownEnumValue: PaymentMethod.unknown) this.paymentMethod = PaymentMethod.cash, @JsonKey(unknownEnumValue: PaymentParty.unknown) this.paymentParty = PaymentParty.sender, this.receiverName = '', this.receiverPhone = '', @NullableDateTimeIsoConverter() this.deliveryDate, this.notes, this.captain, this.rider, this.verificationCode, @NullableIntFromJson() this.commissionAmount, @NullableIntFromJson() this.captainEarnings, @JsonKey(unknownEnumValue: ActorType.unknown) this.cancelledBy, @DateTimeIsoConverter() required this.createdAt, @NullableDateTimeIsoConverter() this.acceptedAt, @NullableDateTimeIsoConverter() this.pickedUpAt, @NullableDateTimeIsoConverter() this.deliveredAt}): super._();
  factory _MailRequest.fromJson(Map<String, dynamic> json) => _$MailRequestFromJson(json);

@override@IntFromJson() final  int id;
@override@JsonKey(unknownEnumValue: MailStatus.unknown) final  MailStatus status;
@override@JsonKey(unknownEnumValue: MailTrackingStatus.unknown) final  MailTrackingStatus? trackingStatus;
@override final  RidePoint pickup;
@override final  RidePoint dropoff;
@override final  GovernorateRef? fromGovernorate;
@override final  GovernorateRef? toGovernorate;
@override@JsonKey() final  String mailType;
@override@IntFromJson() final  int price;
@override@JsonKey(unknownEnumValue: PaymentMethod.unknown) final  PaymentMethod paymentMethod;
@override@JsonKey(unknownEnumValue: PaymentParty.unknown) final  PaymentParty paymentParty;
@override@JsonKey() final  String receiverName;
@override@JsonKey() final  String receiverPhone;
@override@NullableDateTimeIsoConverter() final  DateTime? deliveryDate;
@override final  String? notes;
@override final  CaptainRef? captain;
@override final  RiderRef? rider;
@override final  String? verificationCode;
@override@NullableIntFromJson() final  int? commissionAmount;
@override@NullableIntFromJson() final  int? captainEarnings;
@override@JsonKey(unknownEnumValue: ActorType.unknown) final  ActorType? cancelledBy;
@override@DateTimeIsoConverter() final  DateTime createdAt;
@override@NullableDateTimeIsoConverter() final  DateTime? acceptedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? pickedUpAt;
@override@NullableDateTimeIsoConverter() final  DateTime? deliveredAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MailRequestCopyWith<_MailRequest> get copyWith => __$MailRequestCopyWithImpl<_MailRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MailRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MailRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.trackingStatus, trackingStatus) || other.trackingStatus == trackingStatus)&&(identical(other.pickup, pickup) || other.pickup == pickup)&&(identical(other.dropoff, dropoff) || other.dropoff == dropoff)&&(identical(other.fromGovernorate, fromGovernorate) || other.fromGovernorate == fromGovernorate)&&(identical(other.toGovernorate, toGovernorate) || other.toGovernorate == toGovernorate)&&(identical(other.mailType, mailType) || other.mailType == mailType)&&(identical(other.price, price) || other.price == price)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.paymentParty, paymentParty) || other.paymentParty == paymentParty)&&(identical(other.receiverName, receiverName) || other.receiverName == receiverName)&&(identical(other.receiverPhone, receiverPhone) || other.receiverPhone == receiverPhone)&&(identical(other.deliveryDate, deliveryDate) || other.deliveryDate == deliveryDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.captain, captain) || other.captain == captain)&&(identical(other.rider, rider) || other.rider == rider)&&(identical(other.verificationCode, verificationCode) || other.verificationCode == verificationCode)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.captainEarnings, captainEarnings) || other.captainEarnings == captainEarnings)&&(identical(other.cancelledBy, cancelledBy) || other.cancelledBy == cancelledBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.acceptedAt, acceptedAt) || other.acceptedAt == acceptedAt)&&(identical(other.pickedUpAt, pickedUpAt) || other.pickedUpAt == pickedUpAt)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,status,trackingStatus,pickup,dropoff,fromGovernorate,toGovernorate,mailType,price,paymentMethod,paymentParty,receiverName,receiverPhone,deliveryDate,notes,captain,rider,verificationCode,commissionAmount,captainEarnings,cancelledBy,createdAt,acceptedAt,pickedUpAt,deliveredAt]);
}

@override
String toString() {
    return 'MailRequest(id: $id, status: $status, trackingStatus: $trackingStatus, pickup: $pickup, dropoff: $dropoff, fromGovernorate: $fromGovernorate, toGovernorate: $toGovernorate, mailType: $mailType, price: $price, paymentMethod: $paymentMethod, paymentParty: $paymentParty, receiverName: $receiverName, receiverPhone: $receiverPhone, deliveryDate: $deliveryDate, notes: $notes, captain: $captain, rider: $rider, verificationCode: $verificationCode, commissionAmount: $commissionAmount, captainEarnings: $captainEarnings, cancelledBy: $cancelledBy, createdAt: $createdAt, acceptedAt: $acceptedAt, pickedUpAt: $pickedUpAt, deliveredAt: $deliveredAt)';
}
}

abstract mixin class _$MailRequestCopyWith<$Res> implements $MailRequestCopyWith<$Res> {
  factory _$MailRequestCopyWith(_MailRequest value, $Res Function(_MailRequest) _then) = __$MailRequestCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id,@JsonKey(unknownEnumValue: MailStatus.unknown) MailStatus status,@JsonKey(unknownEnumValue: MailTrackingStatus.unknown) MailTrackingStatus? trackingStatus, RidePoint pickup, RidePoint dropoff, GovernorateRef? fromGovernorate, GovernorateRef? toGovernorate, String mailType,@IntFromJson() int price,@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod paymentMethod,@JsonKey(unknownEnumValue: PaymentParty.unknown) PaymentParty paymentParty, String receiverName, String receiverPhone,@NullableDateTimeIsoConverter() DateTime? deliveryDate, String? notes, CaptainRef? captain, RiderRef? rider, String? verificationCode,@NullableIntFromJson() int? commissionAmount,@NullableIntFromJson() int? captainEarnings,@JsonKey(unknownEnumValue: ActorType.unknown) ActorType? cancelledBy,@DateTimeIsoConverter() DateTime createdAt,@NullableDateTimeIsoConverter() DateTime? acceptedAt,@NullableDateTimeIsoConverter() DateTime? pickedUpAt,@NullableDateTimeIsoConverter() DateTime? deliveredAt
});

@override $RidePointCopyWith<$Res> get pickup;@override $RidePointCopyWith<$Res> get dropoff;@override $GovernorateRefCopyWith<$Res>? get fromGovernorate;@override $GovernorateRefCopyWith<$Res>? get toGovernorate;@override $CaptainRefCopyWith<$Res>? get captain;@override $RiderRefCopyWith<$Res>? get rider;
}
class __$MailRequestCopyWithImpl<$Res>
    implements _$MailRequestCopyWith<$Res> {
  __$MailRequestCopyWithImpl(this._self, this._then);

  final _MailRequest _self;
  final $Res Function(_MailRequest) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? trackingStatus = freezed,Object? pickup = null,Object? dropoff = null,Object? fromGovernorate = freezed,Object? toGovernorate = freezed,Object? mailType = null,Object? price = null,Object? paymentMethod = null,Object? paymentParty = null,Object? receiverName = null,Object? receiverPhone = null,Object? deliveryDate = freezed,Object? notes = freezed,Object? captain = freezed,Object? rider = freezed,Object? verificationCode = freezed,Object? commissionAmount = freezed,Object? captainEarnings = freezed,Object? cancelledBy = freezed,Object? createdAt = null,Object? acceptedAt = freezed,Object? pickedUpAt = freezed,Object? deliveredAt = freezed,}) {
  return _then(_MailRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MailStatus,trackingStatus: freezed == trackingStatus ? _self.trackingStatus : trackingStatus // ignore: cast_nullable_to_non_nullable
as MailTrackingStatus?,pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as RidePoint,dropoff: null == dropoff ? _self.dropoff : dropoff // ignore: cast_nullable_to_non_nullable
as RidePoint,fromGovernorate: freezed == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,toGovernorate: freezed == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,mailType: null == mailType ? _self.mailType : mailType // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentParty: null == paymentParty ? _self.paymentParty : paymentParty // ignore: cast_nullable_to_non_nullable
as PaymentParty,receiverName: null == receiverName ? _self.receiverName : receiverName // ignore: cast_nullable_to_non_nullable
as String,receiverPhone: null == receiverPhone ? _self.receiverPhone : receiverPhone // ignore: cast_nullable_to_non_nullable
as String,deliveryDate: freezed == deliveryDate ? _self.deliveryDate : deliveryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,captain: freezed == captain ? _self.captain : captain // ignore: cast_nullable_to_non_nullable
as CaptainRef?,rider: freezed == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as RiderRef?,verificationCode: freezed == verificationCode ? _self.verificationCode : verificationCode // ignore: cast_nullable_to_non_nullable
as String?,commissionAmount: freezed == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int?,captainEarnings: freezed == captainEarnings ? _self.captainEarnings : captainEarnings // ignore: cast_nullable_to_non_nullable
as int?,cancelledBy: freezed == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as ActorType?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pickedUpAt: freezed == pickedUpAt ? _self.pickedUpAt : pickedUpAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res> get pickup {
  return $RidePointCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res> get dropoff {
  return $RidePointCopyWith<$Res>(_self.dropoff, (value) {
    return _then(_self.copyWith(dropoff: value));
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
@override
@pragma('vm:prefer-inline')
$CaptainRefCopyWith<$Res>? get captain {
    if (_self.captain == null) {
    return null;
  }

  return $CaptainRefCopyWith<$Res>(_self.captain!, (value) {
    return _then(_self.copyWith(captain: value));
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

// dart format on
