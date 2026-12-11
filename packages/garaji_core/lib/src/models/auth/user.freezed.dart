// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$DeviceInfo {
 String get deviceId;@JsonKey(unknownEnumValue: DevicePlatform.unknown) DevicePlatform get platform; String? get fcmToken; String? get appVersion;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<DeviceInfo> get copyWith => _$DeviceInfoCopyWithImpl<DeviceInfo>(this as DeviceInfo, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as DeviceInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceInfo&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.fcmToken, _this.fcmToken) || other.fcmToken == _this.fcmToken)&&(identical(other.appVersion, _this.appVersion) || other.appVersion == _this.appVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeviceInfo;
  return Object.hash(runtimeType,_this.deviceId,_this.platform,_this.fcmToken,_this.appVersion);
}

@override
String toString() {
  final _this = this as DeviceInfo;
  return 'DeviceInfo(deviceId: ${_this.deviceId}, platform: ${_this.platform}, fcmToken: ${_this.fcmToken}, appVersion: ${_this.appVersion})';
}
}

abstract mixin class $DeviceInfoCopyWith<$Res>  {
  factory $DeviceInfoCopyWith(DeviceInfo value, $Res Function(DeviceInfo) _then) = _$DeviceInfoCopyWithImpl;
@useResult
$Res call({
 String deviceId,@JsonKey(unknownEnumValue: DevicePlatform.unknown) DevicePlatform platform, String? fcmToken, String? appVersion
});
}
class _$DeviceInfoCopyWithImpl<$Res>
    implements $DeviceInfoCopyWith<$Res> {
  _$DeviceInfoCopyWithImpl(this._self, this._then);

  final DeviceInfo _self;
  final $Res Function(DeviceInfo) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = null,Object? platform = null,Object? fcmToken = freezed,Object? appVersion = freezed,}) {
  return _then(DeviceInfo(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as DevicePlatform,fcmToken: freezed == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String?,appVersion: freezed == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

extension DeviceInfoPatterns on DeviceInfo {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceInfo value)  $default,){
final _that = this;
switch (_that) {
case _DeviceInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceInfo value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String deviceId, @JsonKey(unknownEnumValue: DevicePlatform.unknown)  DevicePlatform platform,  String? fcmToken,  String? appVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that.deviceId,_that.platform,_that.fcmToken,_that.appVersion);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String deviceId, @JsonKey(unknownEnumValue: DevicePlatform.unknown)  DevicePlatform platform,  String? fcmToken,  String? appVersion)  $default,) {final _that = this;
switch (_that) {
case _DeviceInfo():
return $default(_that.deviceId,_that.platform,_that.fcmToken,_that.appVersion);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String deviceId, @JsonKey(unknownEnumValue: DevicePlatform.unknown)  DevicePlatform platform,  String? fcmToken,  String? appVersion)?  $default,) {final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that.deviceId,_that.platform,_that.fcmToken,_that.appVersion);case _:
  return null;
}
}
}

@JsonSerializable()

class _DeviceInfo implements DeviceInfo {
  const _DeviceInfo({required this.deviceId, @JsonKey(unknownEnumValue: DevicePlatform.unknown) required this.platform, this.fcmToken, this.appVersion});
  factory _DeviceInfo.fromJson(Map<String, dynamic> json) => _$DeviceInfoFromJson(json);

@override final  String deviceId;
@override@JsonKey(unknownEnumValue: DevicePlatform.unknown) final  DevicePlatform platform;
@override final  String? fcmToken;
@override final  String? appVersion;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceInfoCopyWith<_DeviceInfo> get copyWith => __$DeviceInfoCopyWithImpl<_DeviceInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceInfo&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.fcmToken, fcmToken) || other.fcmToken == fcmToken)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,platform,fcmToken,appVersion);
}

@override
String toString() {
    return 'DeviceInfo(deviceId: $deviceId, platform: $platform, fcmToken: $fcmToken, appVersion: $appVersion)';
}
}

abstract mixin class _$DeviceInfoCopyWith<$Res> implements $DeviceInfoCopyWith<$Res> {
  factory _$DeviceInfoCopyWith(_DeviceInfo value, $Res Function(_DeviceInfo) _then) = __$DeviceInfoCopyWithImpl;
@override @useResult
$Res call({
 String deviceId,@JsonKey(unknownEnumValue: DevicePlatform.unknown) DevicePlatform platform, String? fcmToken, String? appVersion
});
}
class __$DeviceInfoCopyWithImpl<$Res>
    implements _$DeviceInfoCopyWith<$Res> {
  __$DeviceInfoCopyWithImpl(this._self, this._then);

  final _DeviceInfo _self;
  final $Res Function(_DeviceInfo) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? platform = null,Object? fcmToken = freezed,Object? appVersion = freezed,}) {
  return _then(_DeviceInfo(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as DevicePlatform,fcmToken: freezed == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String?,appVersion: freezed == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

mixin _$Rider {
@IntFromJson() int get id; String get phone; String get name; String? get email; String? get profileImage;@NumFromJson() double get rating;@IntFromJson() int get totalRides;@NumFromJson() double get walletBalance;@BoolFromJson() bool get profileComplete;@BoolFromJson() bool get isSuspended; String? get suspensionReason;@NullableDateTimeIsoConverter() DateTime? get createdAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RiderCopyWith<Rider> get copyWith => _$RiderCopyWithImpl<Rider>(this as Rider, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as Rider;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Rider&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.profileImage, _this.profileImage) || other.profileImage == _this.profileImage)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.totalRides, _this.totalRides) || other.totalRides == _this.totalRides)&&(identical(other.walletBalance, _this.walletBalance) || other.walletBalance == _this.walletBalance)&&(identical(other.profileComplete, _this.profileComplete) || other.profileComplete == _this.profileComplete)&&(identical(other.isSuspended, _this.isSuspended) || other.isSuspended == _this.isSuspended)&&(identical(other.suspensionReason, _this.suspensionReason) || other.suspensionReason == _this.suspensionReason)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Rider;
  return Object.hash(runtimeType,_this.id,_this.phone,_this.name,_this.email,_this.profileImage,_this.rating,_this.totalRides,_this.walletBalance,_this.profileComplete,_this.isSuspended,_this.suspensionReason,_this.createdAt);
}

@override
String toString() {
  final _this = this as Rider;
  return 'Rider(id: ${_this.id}, phone: ${_this.phone}, name: ${_this.name}, email: ${_this.email}, profileImage: ${_this.profileImage}, rating: ${_this.rating}, totalRides: ${_this.totalRides}, walletBalance: ${_this.walletBalance}, profileComplete: ${_this.profileComplete}, isSuspended: ${_this.isSuspended}, suspensionReason: ${_this.suspensionReason}, createdAt: ${_this.createdAt})';
}
}

abstract mixin class $RiderCopyWith<$Res>  {
  factory $RiderCopyWith(Rider value, $Res Function(Rider) _then) = _$RiderCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String phone, String name, String? email, String? profileImage,@NumFromJson() double rating,@IntFromJson() int totalRides,@NumFromJson() double walletBalance,@BoolFromJson() bool profileComplete,@BoolFromJson() bool isSuspended, String? suspensionReason,@NullableDateTimeIsoConverter() DateTime? createdAt
});
}
class _$RiderCopyWithImpl<$Res>
    implements $RiderCopyWith<$Res> {
  _$RiderCopyWithImpl(this._self, this._then);

  final Rider _self;
  final $Res Function(Rider) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? phone = null,Object? name = null,Object? email = freezed,Object? profileImage = freezed,Object? rating = null,Object? totalRides = null,Object? walletBalance = null,Object? profileComplete = null,Object? isSuspended = null,Object? suspensionReason = freezed,Object? createdAt = freezed,}) {
  return _then(Rider(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,totalRides: null == totalRides ? _self.totalRides : totalRides // ignore: cast_nullable_to_non_nullable
as int,walletBalance: null == walletBalance ? _self.walletBalance : walletBalance // ignore: cast_nullable_to_non_nullable
as double,profileComplete: null == profileComplete ? _self.profileComplete : profileComplete // ignore: cast_nullable_to_non_nullable
as bool,isSuspended: null == isSuspended ? _self.isSuspended : isSuspended // ignore: cast_nullable_to_non_nullable
as bool,suspensionReason: freezed == suspensionReason ? _self.suspensionReason : suspensionReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
}

extension RiderPatterns on Rider {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Rider value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Rider() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Rider value)  $default,){
final _that = this;
switch (_that) {
case _Rider():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Rider value)?  $default,){
final _that = this;
switch (_that) {
case _Rider() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String phone,  String name,  String? email,  String? profileImage, @NumFromJson()  double rating, @IntFromJson()  int totalRides, @NumFromJson()  double walletBalance, @BoolFromJson()  bool profileComplete, @BoolFromJson()  bool isSuspended,  String? suspensionReason, @NullableDateTimeIsoConverter()  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Rider() when $default != null:
return $default(_that.id,_that.phone,_that.name,_that.email,_that.profileImage,_that.rating,_that.totalRides,_that.walletBalance,_that.profileComplete,_that.isSuspended,_that.suspensionReason,_that.createdAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String phone,  String name,  String? email,  String? profileImage, @NumFromJson()  double rating, @IntFromJson()  int totalRides, @NumFromJson()  double walletBalance, @BoolFromJson()  bool profileComplete, @BoolFromJson()  bool isSuspended,  String? suspensionReason, @NullableDateTimeIsoConverter()  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Rider():
return $default(_that.id,_that.phone,_that.name,_that.email,_that.profileImage,_that.rating,_that.totalRides,_that.walletBalance,_that.profileComplete,_that.isSuspended,_that.suspensionReason,_that.createdAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String phone,  String name,  String? email,  String? profileImage, @NumFromJson()  double rating, @IntFromJson()  int totalRides, @NumFromJson()  double walletBalance, @BoolFromJson()  bool profileComplete, @BoolFromJson()  bool isSuspended,  String? suspensionReason, @NullableDateTimeIsoConverter()  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Rider() when $default != null:
return $default(_that.id,_that.phone,_that.name,_that.email,_that.profileImage,_that.rating,_that.totalRides,_that.walletBalance,_that.profileComplete,_that.isSuspended,_that.suspensionReason,_that.createdAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _Rider implements Rider {
  const _Rider({@IntFromJson() required this.id, required this.phone, this.name = '', this.email, this.profileImage, @NumFromJson() this.rating = 5, @IntFromJson() this.totalRides = 0, @NumFromJson() this.walletBalance = 0, @BoolFromJson() this.profileComplete = false, @BoolFromJson() this.isSuspended = false, this.suspensionReason, @NullableDateTimeIsoConverter() this.createdAt});
  factory _Rider.fromJson(Map<String, dynamic> json) => _$RiderFromJson(json);

@override@IntFromJson() final  int id;
@override final  String phone;
@override@JsonKey() final  String name;
@override final  String? email;
@override final  String? profileImage;
@override@JsonKey()@NumFromJson() final  double rating;
@override@JsonKey()@IntFromJson() final  int totalRides;
@override@JsonKey()@NumFromJson() final  double walletBalance;
@override@JsonKey()@BoolFromJson() final  bool profileComplete;
@override@JsonKey()@BoolFromJson() final  bool isSuspended;
@override final  String? suspensionReason;
@override@NullableDateTimeIsoConverter() final  DateTime? createdAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RiderCopyWith<_Rider> get copyWith => __$RiderCopyWithImpl<_Rider>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RiderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Rider&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.totalRides, totalRides) || other.totalRides == totalRides)&&(identical(other.walletBalance, walletBalance) || other.walletBalance == walletBalance)&&(identical(other.profileComplete, profileComplete) || other.profileComplete == profileComplete)&&(identical(other.isSuspended, isSuspended) || other.isSuspended == isSuspended)&&(identical(other.suspensionReason, suspensionReason) || other.suspensionReason == suspensionReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,phone,name,email,profileImage,rating,totalRides,walletBalance,profileComplete,isSuspended,suspensionReason,createdAt);
}

@override
String toString() {
    return 'Rider(id: $id, phone: $phone, name: $name, email: $email, profileImage: $profileImage, rating: $rating, totalRides: $totalRides, walletBalance: $walletBalance, profileComplete: $profileComplete, isSuspended: $isSuspended, suspensionReason: $suspensionReason, createdAt: $createdAt)';
}
}

abstract mixin class _$RiderCopyWith<$Res> implements $RiderCopyWith<$Res> {
  factory _$RiderCopyWith(_Rider value, $Res Function(_Rider) _then) = __$RiderCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String phone, String name, String? email, String? profileImage,@NumFromJson() double rating,@IntFromJson() int totalRides,@NumFromJson() double walletBalance,@BoolFromJson() bool profileComplete,@BoolFromJson() bool isSuspended, String? suspensionReason,@NullableDateTimeIsoConverter() DateTime? createdAt
});
}
class __$RiderCopyWithImpl<$Res>
    implements _$RiderCopyWith<$Res> {
  __$RiderCopyWithImpl(this._self, this._then);

  final _Rider _self;
  final $Res Function(_Rider) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? phone = null,Object? name = null,Object? email = freezed,Object? profileImage = freezed,Object? rating = null,Object? totalRides = null,Object? walletBalance = null,Object? profileComplete = null,Object? isSuspended = null,Object? suspensionReason = freezed,Object? createdAt = freezed,}) {
  return _then(_Rider(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,totalRides: null == totalRides ? _self.totalRides : totalRides // ignore: cast_nullable_to_non_nullable
as int,walletBalance: null == walletBalance ? _self.walletBalance : walletBalance // ignore: cast_nullable_to_non_nullable
as double,profileComplete: null == profileComplete ? _self.profileComplete : profileComplete // ignore: cast_nullable_to_non_nullable
as bool,isSuspended: null == isSuspended ? _self.isSuspended : isSuspended // ignore: cast_nullable_to_non_nullable
as bool,suspensionReason: freezed == suspensionReason ? _self.suspensionReason : suspensionReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
}

mixin _$Captain {
@IntFromJson() int get id; String get phone; String get name; String? get email;@JsonKey(unknownEnumValue: AccountStatus.unknown) AccountStatus get status; String? get rejectionReason;@BoolFromJson() bool get isSuspended; String? get suspensionReason;@NumFromJson() double get walletBalance;@NumFromJson() double get rating;@IntFromJson() int get totalTrips;@NullableIntFromJson() int? get defaultVehicleId; String? get profileImage; String? get licenseImage; String? get idCardFront; String? get idCardBack; String? get nationalId; String? get licenseNumber;@NullableDateTimeIsoConverter() DateTime? get createdAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptainCopyWith<Captain> get copyWith => _$CaptainCopyWithImpl<Captain>(this as Captain, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as Captain;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Captain&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.rejectionReason, _this.rejectionReason) || other.rejectionReason == _this.rejectionReason)&&(identical(other.isSuspended, _this.isSuspended) || other.isSuspended == _this.isSuspended)&&(identical(other.suspensionReason, _this.suspensionReason) || other.suspensionReason == _this.suspensionReason)&&(identical(other.walletBalance, _this.walletBalance) || other.walletBalance == _this.walletBalance)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.totalTrips, _this.totalTrips) || other.totalTrips == _this.totalTrips)&&(identical(other.defaultVehicleId, _this.defaultVehicleId) || other.defaultVehicleId == _this.defaultVehicleId)&&(identical(other.profileImage, _this.profileImage) || other.profileImage == _this.profileImage)&&(identical(other.licenseImage, _this.licenseImage) || other.licenseImage == _this.licenseImage)&&(identical(other.idCardFront, _this.idCardFront) || other.idCardFront == _this.idCardFront)&&(identical(other.idCardBack, _this.idCardBack) || other.idCardBack == _this.idCardBack)&&(identical(other.nationalId, _this.nationalId) || other.nationalId == _this.nationalId)&&(identical(other.licenseNumber, _this.licenseNumber) || other.licenseNumber == _this.licenseNumber)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Captain;
  return Object.hashAll([runtimeType,_this.id,_this.phone,_this.name,_this.email,_this.status,_this.rejectionReason,_this.isSuspended,_this.suspensionReason,_this.walletBalance,_this.rating,_this.totalTrips,_this.defaultVehicleId,_this.profileImage,_this.licenseImage,_this.idCardFront,_this.idCardBack,_this.nationalId,_this.licenseNumber,_this.createdAt]);
}

@override
String toString() {
  final _this = this as Captain;
  return 'Captain(id: ${_this.id}, phone: ${_this.phone}, name: ${_this.name}, email: ${_this.email}, status: ${_this.status}, rejectionReason: ${_this.rejectionReason}, isSuspended: ${_this.isSuspended}, suspensionReason: ${_this.suspensionReason}, walletBalance: ${_this.walletBalance}, rating: ${_this.rating}, totalTrips: ${_this.totalTrips}, defaultVehicleId: ${_this.defaultVehicleId}, profileImage: ${_this.profileImage}, licenseImage: ${_this.licenseImage}, idCardFront: ${_this.idCardFront}, idCardBack: ${_this.idCardBack}, nationalId: ${_this.nationalId}, licenseNumber: ${_this.licenseNumber}, createdAt: ${_this.createdAt})';
}
}

abstract mixin class $CaptainCopyWith<$Res>  {
  factory $CaptainCopyWith(Captain value, $Res Function(Captain) _then) = _$CaptainCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String phone, String name, String? email,@JsonKey(unknownEnumValue: AccountStatus.unknown) AccountStatus status, String? rejectionReason,@BoolFromJson() bool isSuspended, String? suspensionReason,@NumFromJson() double walletBalance,@NumFromJson() double rating,@IntFromJson() int totalTrips,@NullableIntFromJson() int? defaultVehicleId, String? profileImage, String? licenseImage, String? idCardFront, String? idCardBack, String? nationalId, String? licenseNumber,@NullableDateTimeIsoConverter() DateTime? createdAt
});
}
class _$CaptainCopyWithImpl<$Res>
    implements $CaptainCopyWith<$Res> {
  _$CaptainCopyWithImpl(this._self, this._then);

  final Captain _self;
  final $Res Function(Captain) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? phone = null,Object? name = null,Object? email = freezed,Object? status = null,Object? rejectionReason = freezed,Object? isSuspended = null,Object? suspensionReason = freezed,Object? walletBalance = null,Object? rating = null,Object? totalTrips = null,Object? defaultVehicleId = freezed,Object? profileImage = freezed,Object? licenseImage = freezed,Object? idCardFront = freezed,Object? idCardBack = freezed,Object? nationalId = freezed,Object? licenseNumber = freezed,Object? createdAt = freezed,}) {
  return _then(Captain(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,isSuspended: null == isSuspended ? _self.isSuspended : isSuspended // ignore: cast_nullable_to_non_nullable
as bool,suspensionReason: freezed == suspensionReason ? _self.suspensionReason : suspensionReason // ignore: cast_nullable_to_non_nullable
as String?,walletBalance: null == walletBalance ? _self.walletBalance : walletBalance // ignore: cast_nullable_to_non_nullable
as double,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,totalTrips: null == totalTrips ? _self.totalTrips : totalTrips // ignore: cast_nullable_to_non_nullable
as int,defaultVehicleId: freezed == defaultVehicleId ? _self.defaultVehicleId : defaultVehicleId // ignore: cast_nullable_to_non_nullable
as int?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,licenseImage: freezed == licenseImage ? _self.licenseImage : licenseImage // ignore: cast_nullable_to_non_nullable
as String?,idCardFront: freezed == idCardFront ? _self.idCardFront : idCardFront // ignore: cast_nullable_to_non_nullable
as String?,idCardBack: freezed == idCardBack ? _self.idCardBack : idCardBack // ignore: cast_nullable_to_non_nullable
as String?,nationalId: freezed == nationalId ? _self.nationalId : nationalId // ignore: cast_nullable_to_non_nullable
as String?,licenseNumber: freezed == licenseNumber ? _self.licenseNumber : licenseNumber // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
}

extension CaptainPatterns on Captain {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Captain value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Captain() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Captain value)  $default,){
final _that = this;
switch (_that) {
case _Captain():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Captain value)?  $default,){
final _that = this;
switch (_that) {
case _Captain() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String phone,  String name,  String? email, @JsonKey(unknownEnumValue: AccountStatus.unknown)  AccountStatus status,  String? rejectionReason, @BoolFromJson()  bool isSuspended,  String? suspensionReason, @NumFromJson()  double walletBalance, @NumFromJson()  double rating, @IntFromJson()  int totalTrips, @NullableIntFromJson()  int? defaultVehicleId,  String? profileImage,  String? licenseImage,  String? idCardFront,  String? idCardBack,  String? nationalId,  String? licenseNumber, @NullableDateTimeIsoConverter()  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Captain() when $default != null:
return $default(_that.id,_that.phone,_that.name,_that.email,_that.status,_that.rejectionReason,_that.isSuspended,_that.suspensionReason,_that.walletBalance,_that.rating,_that.totalTrips,_that.defaultVehicleId,_that.profileImage,_that.licenseImage,_that.idCardFront,_that.idCardBack,_that.nationalId,_that.licenseNumber,_that.createdAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String phone,  String name,  String? email, @JsonKey(unknownEnumValue: AccountStatus.unknown)  AccountStatus status,  String? rejectionReason, @BoolFromJson()  bool isSuspended,  String? suspensionReason, @NumFromJson()  double walletBalance, @NumFromJson()  double rating, @IntFromJson()  int totalTrips, @NullableIntFromJson()  int? defaultVehicleId,  String? profileImage,  String? licenseImage,  String? idCardFront,  String? idCardBack,  String? nationalId,  String? licenseNumber, @NullableDateTimeIsoConverter()  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Captain():
return $default(_that.id,_that.phone,_that.name,_that.email,_that.status,_that.rejectionReason,_that.isSuspended,_that.suspensionReason,_that.walletBalance,_that.rating,_that.totalTrips,_that.defaultVehicleId,_that.profileImage,_that.licenseImage,_that.idCardFront,_that.idCardBack,_that.nationalId,_that.licenseNumber,_that.createdAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String phone,  String name,  String? email, @JsonKey(unknownEnumValue: AccountStatus.unknown)  AccountStatus status,  String? rejectionReason, @BoolFromJson()  bool isSuspended,  String? suspensionReason, @NumFromJson()  double walletBalance, @NumFromJson()  double rating, @IntFromJson()  int totalTrips, @NullableIntFromJson()  int? defaultVehicleId,  String? profileImage,  String? licenseImage,  String? idCardFront,  String? idCardBack,  String? nationalId,  String? licenseNumber, @NullableDateTimeIsoConverter()  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Captain() when $default != null:
return $default(_that.id,_that.phone,_that.name,_that.email,_that.status,_that.rejectionReason,_that.isSuspended,_that.suspensionReason,_that.walletBalance,_that.rating,_that.totalTrips,_that.defaultVehicleId,_that.profileImage,_that.licenseImage,_that.idCardFront,_that.idCardBack,_that.nationalId,_that.licenseNumber,_that.createdAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _Captain extends Captain {
  const _Captain({@IntFromJson() required this.id, required this.phone, this.name = '', this.email, @JsonKey(unknownEnumValue: AccountStatus.unknown) this.status = AccountStatus.pending, this.rejectionReason, @BoolFromJson() this.isSuspended = false, this.suspensionReason, @NumFromJson() this.walletBalance = 0, @NumFromJson() this.rating = 5, @IntFromJson() this.totalTrips = 0, @NullableIntFromJson() this.defaultVehicleId, this.profileImage, this.licenseImage, this.idCardFront, this.idCardBack, this.nationalId, this.licenseNumber, @NullableDateTimeIsoConverter() this.createdAt}): super._();
  factory _Captain.fromJson(Map<String, dynamic> json) => _$CaptainFromJson(json);

@override@IntFromJson() final  int id;
@override final  String phone;
@override@JsonKey() final  String name;
@override final  String? email;
@override@JsonKey(unknownEnumValue: AccountStatus.unknown) final  AccountStatus status;
@override final  String? rejectionReason;
@override@JsonKey()@BoolFromJson() final  bool isSuspended;
@override final  String? suspensionReason;
@override@JsonKey()@NumFromJson() final  double walletBalance;
@override@JsonKey()@NumFromJson() final  double rating;
@override@JsonKey()@IntFromJson() final  int totalTrips;
@override@NullableIntFromJson() final  int? defaultVehicleId;
@override final  String? profileImage;
@override final  String? licenseImage;
@override final  String? idCardFront;
@override final  String? idCardBack;
@override final  String? nationalId;
@override final  String? licenseNumber;
@override@NullableDateTimeIsoConverter() final  DateTime? createdAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptainCopyWith<_Captain> get copyWith => __$CaptainCopyWithImpl<_Captain>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptainToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Captain&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.status, status) || other.status == status)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&(identical(other.isSuspended, isSuspended) || other.isSuspended == isSuspended)&&(identical(other.suspensionReason, suspensionReason) || other.suspensionReason == suspensionReason)&&(identical(other.walletBalance, walletBalance) || other.walletBalance == walletBalance)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.totalTrips, totalTrips) || other.totalTrips == totalTrips)&&(identical(other.defaultVehicleId, defaultVehicleId) || other.defaultVehicleId == defaultVehicleId)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage)&&(identical(other.licenseImage, licenseImage) || other.licenseImage == licenseImage)&&(identical(other.idCardFront, idCardFront) || other.idCardFront == idCardFront)&&(identical(other.idCardBack, idCardBack) || other.idCardBack == idCardBack)&&(identical(other.nationalId, nationalId) || other.nationalId == nationalId)&&(identical(other.licenseNumber, licenseNumber) || other.licenseNumber == licenseNumber)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,phone,name,email,status,rejectionReason,isSuspended,suspensionReason,walletBalance,rating,totalTrips,defaultVehicleId,profileImage,licenseImage,idCardFront,idCardBack,nationalId,licenseNumber,createdAt]);
}

@override
String toString() {
    return 'Captain(id: $id, phone: $phone, name: $name, email: $email, status: $status, rejectionReason: $rejectionReason, isSuspended: $isSuspended, suspensionReason: $suspensionReason, walletBalance: $walletBalance, rating: $rating, totalTrips: $totalTrips, defaultVehicleId: $defaultVehicleId, profileImage: $profileImage, licenseImage: $licenseImage, idCardFront: $idCardFront, idCardBack: $idCardBack, nationalId: $nationalId, licenseNumber: $licenseNumber, createdAt: $createdAt)';
}
}

abstract mixin class _$CaptainCopyWith<$Res> implements $CaptainCopyWith<$Res> {
  factory _$CaptainCopyWith(_Captain value, $Res Function(_Captain) _then) = __$CaptainCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String phone, String name, String? email,@JsonKey(unknownEnumValue: AccountStatus.unknown) AccountStatus status, String? rejectionReason,@BoolFromJson() bool isSuspended, String? suspensionReason,@NumFromJson() double walletBalance,@NumFromJson() double rating,@IntFromJson() int totalTrips,@NullableIntFromJson() int? defaultVehicleId, String? profileImage, String? licenseImage, String? idCardFront, String? idCardBack, String? nationalId, String? licenseNumber,@NullableDateTimeIsoConverter() DateTime? createdAt
});
}
class __$CaptainCopyWithImpl<$Res>
    implements _$CaptainCopyWith<$Res> {
  __$CaptainCopyWithImpl(this._self, this._then);

  final _Captain _self;
  final $Res Function(_Captain) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? phone = null,Object? name = null,Object? email = freezed,Object? status = null,Object? rejectionReason = freezed,Object? isSuspended = null,Object? suspensionReason = freezed,Object? walletBalance = null,Object? rating = null,Object? totalTrips = null,Object? defaultVehicleId = freezed,Object? profileImage = freezed,Object? licenseImage = freezed,Object? idCardFront = freezed,Object? idCardBack = freezed,Object? nationalId = freezed,Object? licenseNumber = freezed,Object? createdAt = freezed,}) {
  return _then(_Captain(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,isSuspended: null == isSuspended ? _self.isSuspended : isSuspended // ignore: cast_nullable_to_non_nullable
as bool,suspensionReason: freezed == suspensionReason ? _self.suspensionReason : suspensionReason // ignore: cast_nullable_to_non_nullable
as String?,walletBalance: null == walletBalance ? _self.walletBalance : walletBalance // ignore: cast_nullable_to_non_nullable
as double,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,totalTrips: null == totalTrips ? _self.totalTrips : totalTrips // ignore: cast_nullable_to_non_nullable
as int,defaultVehicleId: freezed == defaultVehicleId ? _self.defaultVehicleId : defaultVehicleId // ignore: cast_nullable_to_non_nullable
as int?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,licenseImage: freezed == licenseImage ? _self.licenseImage : licenseImage // ignore: cast_nullable_to_non_nullable
as String?,idCardFront: freezed == idCardFront ? _self.idCardFront : idCardFront // ignore: cast_nullable_to_non_nullable
as String?,idCardBack: freezed == idCardBack ? _self.idCardBack : idCardBack // ignore: cast_nullable_to_non_nullable
as String?,nationalId: freezed == nationalId ? _self.nationalId : nationalId // ignore: cast_nullable_to_non_nullable
as String?,licenseNumber: freezed == licenseNumber ? _self.licenseNumber : licenseNumber // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
}

mixin _$AuthSession {
 String get token;@JsonKey(unknownEnumValue: UserType.unknown) UserType get userType; Map<String, dynamic> get user;@BoolFromJson() bool get isNew;@BoolFromJson() bool get profileComplete;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthSessionCopyWith<AuthSession> get copyWith => _$AuthSessionCopyWithImpl<AuthSession>(this as AuthSession, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as AuthSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSession&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.userType, _this.userType) || other.userType == _this.userType)&&const DeepCollectionEquality().equals(other.user, _this.user)&&(identical(other.isNew, _this.isNew) || other.isNew == _this.isNew)&&(identical(other.profileComplete, _this.profileComplete) || other.profileComplete == _this.profileComplete));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthSession;
  return Object.hash(runtimeType,_this.token,_this.userType,const DeepCollectionEquality().hash(_this.user),_this.isNew,_this.profileComplete);
}

@override
String toString() {
  final _this = this as AuthSession;
  return 'AuthSession(token: ${_this.token}, userType: ${_this.userType}, user: ${_this.user}, isNew: ${_this.isNew}, profileComplete: ${_this.profileComplete})';
}
}

abstract mixin class $AuthSessionCopyWith<$Res>  {
  factory $AuthSessionCopyWith(AuthSession value, $Res Function(AuthSession) _then) = _$AuthSessionCopyWithImpl;
@useResult
$Res call({
 String token,@JsonKey(unknownEnumValue: UserType.unknown) UserType userType, Map<String, dynamic> user,@BoolFromJson() bool isNew,@BoolFromJson() bool profileComplete
});
}
class _$AuthSessionCopyWithImpl<$Res>
    implements $AuthSessionCopyWith<$Res> {
  _$AuthSessionCopyWithImpl(this._self, this._then);

  final AuthSession _self;
  final $Res Function(AuthSession) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? userType = null,Object? user = null,Object? isNew = null,Object? profileComplete = null,}) {
  return _then(AuthSession(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,profileComplete: null == profileComplete ? _self.profileComplete : profileComplete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

extension AuthSessionPatterns on AuthSession {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthSession value)  $default,){
final _that = this;
switch (_that) {
case _AuthSession():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthSession value)?  $default,){
final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token, @JsonKey(unknownEnumValue: UserType.unknown)  UserType userType,  Map<String, dynamic> user, @BoolFromJson()  bool isNew, @BoolFromJson()  bool profileComplete)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that.token,_that.userType,_that.user,_that.isNew,_that.profileComplete);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token, @JsonKey(unknownEnumValue: UserType.unknown)  UserType userType,  Map<String, dynamic> user, @BoolFromJson()  bool isNew, @BoolFromJson()  bool profileComplete)  $default,) {final _that = this;
switch (_that) {
case _AuthSession():
return $default(_that.token,_that.userType,_that.user,_that.isNew,_that.profileComplete);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token, @JsonKey(unknownEnumValue: UserType.unknown)  UserType userType,  Map<String, dynamic> user, @BoolFromJson()  bool isNew, @BoolFromJson()  bool profileComplete)?  $default,) {final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that.token,_that.userType,_that.user,_that.isNew,_that.profileComplete);case _:
  return null;
}
}
}

@JsonSerializable()

class _AuthSession extends AuthSession {
  const _AuthSession({required this.token, @JsonKey(unknownEnumValue: UserType.unknown) required this.userType,  Map<String, dynamic> user = const <String, dynamic>{}, @BoolFromJson() this.isNew = false, @BoolFromJson() this.profileComplete = true}): _user = user,super._();
  factory _AuthSession.fromJson(Map<String, dynamic> json) => _$AuthSessionFromJson(json);

@override final  String token;
@override@JsonKey(unknownEnumValue: UserType.unknown) final  UserType userType;
 final  Map<String, dynamic> _user;
@override@JsonKey() Map<String, dynamic> get user {
  if (_user is EqualUnmodifiableMapView) return _user;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_user);
}

@override@JsonKey()@BoolFromJson() final  bool isNew;
@override@JsonKey()@BoolFromJson() final  bool profileComplete;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthSessionCopyWith<_AuthSession> get copyWith => __$AuthSessionCopyWithImpl<_AuthSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthSession&&(identical(other.token, token) || other.token == token)&&(identical(other.userType, userType) || other.userType == userType)&&const DeepCollectionEquality().equals(other.user, _user)&&(identical(other.isNew, isNew) || other.isNew == isNew)&&(identical(other.profileComplete, profileComplete) || other.profileComplete == profileComplete));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,userType,const DeepCollectionEquality().hash(_user),isNew,profileComplete);
}

@override
String toString() {
    return 'AuthSession(token: $token, userType: $userType, user: $user, isNew: $isNew, profileComplete: $profileComplete)';
}
}

abstract mixin class _$AuthSessionCopyWith<$Res> implements $AuthSessionCopyWith<$Res> {
  factory _$AuthSessionCopyWith(_AuthSession value, $Res Function(_AuthSession) _then) = __$AuthSessionCopyWithImpl;
@override @useResult
$Res call({
 String token,@JsonKey(unknownEnumValue: UserType.unknown) UserType userType, Map<String, dynamic> user,@BoolFromJson() bool isNew,@BoolFromJson() bool profileComplete
});
}
class __$AuthSessionCopyWithImpl<$Res>
    implements _$AuthSessionCopyWith<$Res> {
  __$AuthSessionCopyWithImpl(this._self, this._then);

  final _AuthSession _self;
  final $Res Function(_AuthSession) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? userType = null,Object? user = null,Object? isNew = null,Object? profileComplete = null,}) {
  return _then(_AuthSession(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,user: null == user ? _self._user : user // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,profileComplete: null == profileComplete ? _self.profileComplete : profileComplete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

// dart format on
