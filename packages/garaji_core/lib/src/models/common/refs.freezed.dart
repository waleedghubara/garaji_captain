// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'refs.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$GovernorateRef {
@IntFromJson() int get id; String get nameAr;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<GovernorateRef> get copyWith => _$GovernorateRefCopyWithImpl<GovernorateRef>(this as GovernorateRef, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as GovernorateRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GovernorateRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GovernorateRef;
  return Object.hash(runtimeType,_this.id,_this.nameAr);
}

@override
String toString() {
  final _this = this as GovernorateRef;
  return 'GovernorateRef(id: ${_this.id}, nameAr: ${_this.nameAr})';
}
}

abstract mixin class $GovernorateRefCopyWith<$Res>  {
  factory $GovernorateRefCopyWith(GovernorateRef value, $Res Function(GovernorateRef) _then) = _$GovernorateRefCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String nameAr
});
}
class _$GovernorateRefCopyWithImpl<$Res>
    implements $GovernorateRefCopyWith<$Res> {
  _$GovernorateRefCopyWithImpl(this._self, this._then);

  final GovernorateRef _self;
  final $Res Function(GovernorateRef) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameAr = null,}) {
  return _then(GovernorateRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

extension GovernorateRefPatterns on GovernorateRef {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GovernorateRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GovernorateRef() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GovernorateRef value)  $default,){
final _that = this;
switch (_that) {
case _GovernorateRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GovernorateRef value)?  $default,){
final _that = this;
switch (_that) {
case _GovernorateRef() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GovernorateRef() when $default != null:
return $default(_that.id,_that.nameAr);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr)  $default,) {final _that = this;
switch (_that) {
case _GovernorateRef():
return $default(_that.id,_that.nameAr);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String nameAr)?  $default,) {final _that = this;
switch (_that) {
case _GovernorateRef() when $default != null:
return $default(_that.id,_that.nameAr);case _:
  return null;
}
}
}

@JsonSerializable()

class _GovernorateRef implements GovernorateRef {
  const _GovernorateRef({@IntFromJson() required this.id, required this.nameAr});
  factory _GovernorateRef.fromJson(Map<String, dynamic> json) => _$GovernorateRefFromJson(json);

@override@IntFromJson() final  int id;
@override final  String nameAr;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GovernorateRefCopyWith<_GovernorateRef> get copyWith => __$GovernorateRefCopyWithImpl<_GovernorateRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GovernorateRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GovernorateRef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameAr);
}

@override
String toString() {
    return 'GovernorateRef(id: $id, nameAr: $nameAr)';
}
}

abstract mixin class _$GovernorateRefCopyWith<$Res> implements $GovernorateRefCopyWith<$Res> {
  factory _$GovernorateRefCopyWith(_GovernorateRef value, $Res Function(_GovernorateRef) _then) = __$GovernorateRefCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String nameAr
});
}
class __$GovernorateRefCopyWithImpl<$Res>
    implements _$GovernorateRefCopyWith<$Res> {
  __$GovernorateRefCopyWithImpl(this._self, this._then);

  final _GovernorateRef _self;
  final $Res Function(_GovernorateRef) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameAr = null,}) {
  return _then(_GovernorateRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

mixin _$RidePoint {
@NumFromJson() double get lat;@NumFromJson() double get lng; String? get address;@NullableIntFromJson() int? get governorateId;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RidePointCopyWith<RidePoint> get copyWith => _$RidePointCopyWithImpl<RidePoint>(this as RidePoint, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as RidePoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RidePoint&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.governorateId, _this.governorateId) || other.governorateId == _this.governorateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RidePoint;
  return Object.hash(runtimeType,_this.lat,_this.lng,_this.address,_this.governorateId);
}

@override
String toString() {
  final _this = this as RidePoint;
  return 'RidePoint(lat: ${_this.lat}, lng: ${_this.lng}, address: ${_this.address}, governorateId: ${_this.governorateId})';
}
}

abstract mixin class $RidePointCopyWith<$Res>  {
  factory $RidePointCopyWith(RidePoint value, $Res Function(RidePoint) _then) = _$RidePointCopyWithImpl;
@useResult
$Res call({
@NumFromJson() double lat,@NumFromJson() double lng, String? address,@NullableIntFromJson() int? governorateId
});
}
class _$RidePointCopyWithImpl<$Res>
    implements $RidePointCopyWith<$Res> {
  _$RidePointCopyWithImpl(this._self, this._then);

  final RidePoint _self;
  final $Res Function(RidePoint) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,Object? address = freezed,Object? governorateId = freezed,}) {
  return _then(RidePoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,governorateId: freezed == governorateId ? _self.governorateId : governorateId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

extension RidePointPatterns on RidePoint {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RidePoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RidePoint() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RidePoint value)  $default,){
final _that = this;
switch (_that) {
case _RidePoint():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RidePoint value)?  $default,){
final _that = this;
switch (_that) {
case _RidePoint() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@NumFromJson()  double lat, @NumFromJson()  double lng,  String? address, @NullableIntFromJson()  int? governorateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RidePoint() when $default != null:
return $default(_that.lat,_that.lng,_that.address,_that.governorateId);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@NumFromJson()  double lat, @NumFromJson()  double lng,  String? address, @NullableIntFromJson()  int? governorateId)  $default,) {final _that = this;
switch (_that) {
case _RidePoint():
return $default(_that.lat,_that.lng,_that.address,_that.governorateId);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@NumFromJson()  double lat, @NumFromJson()  double lng,  String? address, @NullableIntFromJson()  int? governorateId)?  $default,) {final _that = this;
switch (_that) {
case _RidePoint() when $default != null:
return $default(_that.lat,_that.lng,_that.address,_that.governorateId);case _:
  return null;
}
}
}

@JsonSerializable()

class _RidePoint implements RidePoint {
  const _RidePoint({@NumFromJson() required this.lat, @NumFromJson() required this.lng, this.address, @NullableIntFromJson() this.governorateId});
  factory _RidePoint.fromJson(Map<String, dynamic> json) => _$RidePointFromJson(json);

@override@NumFromJson() final  double lat;
@override@NumFromJson() final  double lng;
@override final  String? address;
@override@NullableIntFromJson() final  int? governorateId;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RidePointCopyWith<_RidePoint> get copyWith => __$RidePointCopyWithImpl<_RidePoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RidePointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RidePoint&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.address, address) || other.address == address)&&(identical(other.governorateId, governorateId) || other.governorateId == governorateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lat,lng,address,governorateId);
}

@override
String toString() {
    return 'RidePoint(lat: $lat, lng: $lng, address: $address, governorateId: $governorateId)';
}
}

abstract mixin class _$RidePointCopyWith<$Res> implements $RidePointCopyWith<$Res> {
  factory _$RidePointCopyWith(_RidePoint value, $Res Function(_RidePoint) _then) = __$RidePointCopyWithImpl;
@override @useResult
$Res call({
@NumFromJson() double lat,@NumFromJson() double lng, String? address,@NullableIntFromJson() int? governorateId
});
}
class __$RidePointCopyWithImpl<$Res>
    implements _$RidePointCopyWith<$Res> {
  __$RidePointCopyWithImpl(this._self, this._then);

  final _RidePoint _self;
  final $Res Function(_RidePoint) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,Object? address = freezed,Object? governorateId = freezed,}) {
  return _then(_RidePoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,governorateId: freezed == governorateId ? _self.governorateId : governorateId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

mixin _$RouteInfo {
@IntFromJson() int get distanceM;@IntFromJson() int get durationS; String? get polyline;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RouteInfoCopyWith<RouteInfo> get copyWith => _$RouteInfoCopyWithImpl<RouteInfo>(this as RouteInfo, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as RouteInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RouteInfo&&(identical(other.distanceM, _this.distanceM) || other.distanceM == _this.distanceM)&&(identical(other.durationS, _this.durationS) || other.durationS == _this.durationS)&&(identical(other.polyline, _this.polyline) || other.polyline == _this.polyline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RouteInfo;
  return Object.hash(runtimeType,_this.distanceM,_this.durationS,_this.polyline);
}

@override
String toString() {
  final _this = this as RouteInfo;
  return 'RouteInfo(distanceM: ${_this.distanceM}, durationS: ${_this.durationS}, polyline: ${_this.polyline})';
}
}

abstract mixin class $RouteInfoCopyWith<$Res>  {
  factory $RouteInfoCopyWith(RouteInfo value, $Res Function(RouteInfo) _then) = _$RouteInfoCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int distanceM,@IntFromJson() int durationS, String? polyline
});
}
class _$RouteInfoCopyWithImpl<$Res>
    implements $RouteInfoCopyWith<$Res> {
  _$RouteInfoCopyWithImpl(this._self, this._then);

  final RouteInfo _self;
  final $Res Function(RouteInfo) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? distanceM = null,Object? durationS = null,Object? polyline = freezed,}) {
  return _then(RouteInfo(
distanceM: null == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as int,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as int,polyline: freezed == polyline ? _self.polyline : polyline // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

extension RouteInfoPatterns on RouteInfo {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RouteInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RouteInfo() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RouteInfo value)  $default,){
final _that = this;
switch (_that) {
case _RouteInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RouteInfo value)?  $default,){
final _that = this;
switch (_that) {
case _RouteInfo() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int distanceM, @IntFromJson()  int durationS,  String? polyline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RouteInfo() when $default != null:
return $default(_that.distanceM,_that.durationS,_that.polyline);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int distanceM, @IntFromJson()  int durationS,  String? polyline)  $default,) {final _that = this;
switch (_that) {
case _RouteInfo():
return $default(_that.distanceM,_that.durationS,_that.polyline);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int distanceM, @IntFromJson()  int durationS,  String? polyline)?  $default,) {final _that = this;
switch (_that) {
case _RouteInfo() when $default != null:
return $default(_that.distanceM,_that.durationS,_that.polyline);case _:
  return null;
}
}
}

@JsonSerializable()

class _RouteInfo implements RouteInfo {
  const _RouteInfo({@IntFromJson() required this.distanceM, @IntFromJson() required this.durationS, this.polyline});
  factory _RouteInfo.fromJson(Map<String, dynamic> json) => _$RouteInfoFromJson(json);

@override@IntFromJson() final  int distanceM;
@override@IntFromJson() final  int durationS;
@override final  String? polyline;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RouteInfoCopyWith<_RouteInfo> get copyWith => __$RouteInfoCopyWithImpl<_RouteInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RouteInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RouteInfo&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.durationS, durationS) || other.durationS == durationS)&&(identical(other.polyline, polyline) || other.polyline == polyline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,distanceM,durationS,polyline);
}

@override
String toString() {
    return 'RouteInfo(distanceM: $distanceM, durationS: $durationS, polyline: $polyline)';
}
}

abstract mixin class _$RouteInfoCopyWith<$Res> implements $RouteInfoCopyWith<$Res> {
  factory _$RouteInfoCopyWith(_RouteInfo value, $Res Function(_RouteInfo) _then) = __$RouteInfoCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int distanceM,@IntFromJson() int durationS, String? polyline
});
}
class __$RouteInfoCopyWithImpl<$Res>
    implements _$RouteInfoCopyWith<$Res> {
  __$RouteInfoCopyWithImpl(this._self, this._then);

  final _RouteInfo _self;
  final $Res Function(_RouteInfo) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? distanceM = null,Object? durationS = null,Object? polyline = freezed,}) {
  return _then(_RouteInfo(
distanceM: null == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as int,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as int,polyline: freezed == polyline ? _self.polyline : polyline // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

mixin _$PriceLine {
 String get key; String get labelAr;@IntFromJson() int get amount;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceLineCopyWith<PriceLine> get copyWith => _$PriceLineCopyWithImpl<PriceLine>(this as PriceLine, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as PriceLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceLine&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.labelAr, _this.labelAr) || other.labelAr == _this.labelAr)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PriceLine;
  return Object.hash(runtimeType,_this.key,_this.labelAr,_this.amount);
}

@override
String toString() {
  final _this = this as PriceLine;
  return 'PriceLine(key: ${_this.key}, labelAr: ${_this.labelAr}, amount: ${_this.amount})';
}
}

abstract mixin class $PriceLineCopyWith<$Res>  {
  factory $PriceLineCopyWith(PriceLine value, $Res Function(PriceLine) _then) = _$PriceLineCopyWithImpl;
@useResult
$Res call({
 String key, String labelAr,@IntFromJson() int amount
});
}
class _$PriceLineCopyWithImpl<$Res>
    implements $PriceLineCopyWith<$Res> {
  _$PriceLineCopyWithImpl(this._self, this._then);

  final PriceLine _self;
  final $Res Function(PriceLine) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? labelAr = null,Object? amount = null,}) {
  return _then(PriceLine(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,labelAr: null == labelAr ? _self.labelAr : labelAr // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

extension PriceLinePatterns on PriceLine {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceLine() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceLine value)  $default,){
final _that = this;
switch (_that) {
case _PriceLine():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceLine value)?  $default,){
final _that = this;
switch (_that) {
case _PriceLine() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String labelAr, @IntFromJson()  int amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceLine() when $default != null:
return $default(_that.key,_that.labelAr,_that.amount);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String labelAr, @IntFromJson()  int amount)  $default,) {final _that = this;
switch (_that) {
case _PriceLine():
return $default(_that.key,_that.labelAr,_that.amount);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String labelAr, @IntFromJson()  int amount)?  $default,) {final _that = this;
switch (_that) {
case _PriceLine() when $default != null:
return $default(_that.key,_that.labelAr,_that.amount);case _:
  return null;
}
}
}

@JsonSerializable()

class _PriceLine implements PriceLine {
  const _PriceLine({required this.key, required this.labelAr, @IntFromJson() required this.amount});
  factory _PriceLine.fromJson(Map<String, dynamic> json) => _$PriceLineFromJson(json);

@override final  String key;
@override final  String labelAr;
@override@IntFromJson() final  int amount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceLineCopyWith<_PriceLine> get copyWith => __$PriceLineCopyWithImpl<_PriceLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PriceLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceLine&&(identical(other.key, key) || other.key == key)&&(identical(other.labelAr, labelAr) || other.labelAr == labelAr)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,labelAr,amount);
}

@override
String toString() {
    return 'PriceLine(key: $key, labelAr: $labelAr, amount: $amount)';
}
}

abstract mixin class _$PriceLineCopyWith<$Res> implements $PriceLineCopyWith<$Res> {
  factory _$PriceLineCopyWith(_PriceLine value, $Res Function(_PriceLine) _then) = __$PriceLineCopyWithImpl;
@override @useResult
$Res call({
 String key, String labelAr,@IntFromJson() int amount
});
}
class __$PriceLineCopyWithImpl<$Res>
    implements _$PriceLineCopyWith<$Res> {
  __$PriceLineCopyWithImpl(this._self, this._then);

  final _PriceLine _self;
  final $Res Function(_PriceLine) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? labelAr = null,Object? amount = null,}) {
  return _then(_PriceLine(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,labelAr: null == labelAr ? _self.labelAr : labelAr // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

mixin _$CaptainRef {
@IntFromJson() int get id; String get name; String? get phone;@NumFromJson() double get rating; String? get photo;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptainRefCopyWith<CaptainRef> get copyWith => _$CaptainRefCopyWithImpl<CaptainRef>(this as CaptainRef, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as CaptainRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptainRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.photo, _this.photo) || other.photo == _this.photo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CaptainRef;
  return Object.hash(runtimeType,_this.id,_this.name,_this.phone,_this.rating,_this.photo);
}

@override
String toString() {
  final _this = this as CaptainRef;
  return 'CaptainRef(id: ${_this.id}, name: ${_this.name}, phone: ${_this.phone}, rating: ${_this.rating}, photo: ${_this.photo})';
}
}

abstract mixin class $CaptainRefCopyWith<$Res>  {
  factory $CaptainRefCopyWith(CaptainRef value, $Res Function(CaptainRef) _then) = _$CaptainRefCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String name, String? phone,@NumFromJson() double rating, String? photo
});
}
class _$CaptainRefCopyWithImpl<$Res>
    implements $CaptainRefCopyWith<$Res> {
  _$CaptainRefCopyWithImpl(this._self, this._then);

  final CaptainRef _self;
  final $Res Function(CaptainRef) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = freezed,Object? rating = null,Object? photo = freezed,}) {
  return _then(CaptainRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

extension CaptainRefPatterns on CaptainRef {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptainRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptainRef() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptainRef value)  $default,){
final _that = this;
switch (_that) {
case _CaptainRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptainRef value)?  $default,){
final _that = this;
switch (_that) {
case _CaptainRef() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String name,  String? phone, @NumFromJson()  double rating,  String? photo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptainRef() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.rating,_that.photo);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String name,  String? phone, @NumFromJson()  double rating,  String? photo)  $default,) {final _that = this;
switch (_that) {
case _CaptainRef():
return $default(_that.id,_that.name,_that.phone,_that.rating,_that.photo);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String name,  String? phone, @NumFromJson()  double rating,  String? photo)?  $default,) {final _that = this;
switch (_that) {
case _CaptainRef() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.rating,_that.photo);case _:
  return null;
}
}
}

@JsonSerializable()

class _CaptainRef implements CaptainRef {
  const _CaptainRef({@IntFromJson() required this.id, required this.name, this.phone, @NumFromJson() this.rating = 5, this.photo});
  factory _CaptainRef.fromJson(Map<String, dynamic> json) => _$CaptainRefFromJson(json);

@override@IntFromJson() final  int id;
@override final  String name;
@override final  String? phone;
@override@JsonKey()@NumFromJson() final  double rating;
@override final  String? photo;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptainRefCopyWith<_CaptainRef> get copyWith => __$CaptainRefCopyWithImpl<_CaptainRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptainRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptainRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.photo, photo) || other.photo == photo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,phone,rating,photo);
}

@override
String toString() {
    return 'CaptainRef(id: $id, name: $name, phone: $phone, rating: $rating, photo: $photo)';
}
}

abstract mixin class _$CaptainRefCopyWith<$Res> implements $CaptainRefCopyWith<$Res> {
  factory _$CaptainRefCopyWith(_CaptainRef value, $Res Function(_CaptainRef) _then) = __$CaptainRefCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String name, String? phone,@NumFromJson() double rating, String? photo
});
}
class __$CaptainRefCopyWithImpl<$Res>
    implements _$CaptainRefCopyWith<$Res> {
  __$CaptainRefCopyWithImpl(this._self, this._then);

  final _CaptainRef _self;
  final $Res Function(_CaptainRef) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = freezed,Object? rating = null,Object? photo = freezed,}) {
  return _then(_CaptainRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

mixin _$RiderRef {
 String get name; String? get phone;@NumFromJson() double get rating;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RiderRefCopyWith<RiderRef> get copyWith => _$RiderRefCopyWithImpl<RiderRef>(this as RiderRef, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as RiderRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RiderRef&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.rating, _this.rating) || other.rating == _this.rating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RiderRef;
  return Object.hash(runtimeType,_this.name,_this.phone,_this.rating);
}

@override
String toString() {
  final _this = this as RiderRef;
  return 'RiderRef(name: ${_this.name}, phone: ${_this.phone}, rating: ${_this.rating})';
}
}

abstract mixin class $RiderRefCopyWith<$Res>  {
  factory $RiderRefCopyWith(RiderRef value, $Res Function(RiderRef) _then) = _$RiderRefCopyWithImpl;
@useResult
$Res call({
 String name, String? phone,@NumFromJson() double rating
});
}
class _$RiderRefCopyWithImpl<$Res>
    implements $RiderRefCopyWith<$Res> {
  _$RiderRefCopyWithImpl(this._self, this._then);

  final RiderRef _self;
  final $Res Function(RiderRef) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? phone = freezed,Object? rating = null,}) {
  return _then(RiderRef(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
}

extension RiderRefPatterns on RiderRef {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RiderRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RiderRef() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RiderRef value)  $default,){
final _that = this;
switch (_that) {
case _RiderRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RiderRef value)?  $default,){
final _that = this;
switch (_that) {
case _RiderRef() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? phone, @NumFromJson()  double rating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RiderRef() when $default != null:
return $default(_that.name,_that.phone,_that.rating);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? phone, @NumFromJson()  double rating)  $default,) {final _that = this;
switch (_that) {
case _RiderRef():
return $default(_that.name,_that.phone,_that.rating);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? phone, @NumFromJson()  double rating)?  $default,) {final _that = this;
switch (_that) {
case _RiderRef() when $default != null:
return $default(_that.name,_that.phone,_that.rating);case _:
  return null;
}
}
}

@JsonSerializable()

class _RiderRef implements RiderRef {
  const _RiderRef({required this.name, this.phone, @NumFromJson() this.rating = 5});
  factory _RiderRef.fromJson(Map<String, dynamic> json) => _$RiderRefFromJson(json);

@override final  String name;
@override final  String? phone;
@override@JsonKey()@NumFromJson() final  double rating;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RiderRefCopyWith<_RiderRef> get copyWith => __$RiderRefCopyWithImpl<_RiderRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RiderRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RiderRef&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.rating, rating) || other.rating == rating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,phone,rating);
}

@override
String toString() {
    return 'RiderRef(name: $name, phone: $phone, rating: $rating)';
}
}

abstract mixin class _$RiderRefCopyWith<$Res> implements $RiderRefCopyWith<$Res> {
  factory _$RiderRefCopyWith(_RiderRef value, $Res Function(_RiderRef) _then) = __$RiderRefCopyWithImpl;
@override @useResult
$Res call({
 String name, String? phone,@NumFromJson() double rating
});
}
class __$RiderRefCopyWithImpl<$Res>
    implements _$RiderRefCopyWith<$Res> {
  __$RiderRefCopyWithImpl(this._self, this._then);

  final _RiderRef _self;
  final $Res Function(_RiderRef) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? phone = freezed,Object? rating = null,}) {
  return _then(_RiderRef(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
}

mixin _$VehicleRef {
 String? get brand; String? get model; String? get color; String? get plate;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleRefCopyWith<VehicleRef> get copyWith => _$VehicleRefCopyWithImpl<VehicleRef>(this as VehicleRef, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as VehicleRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleRef&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.plate, _this.plate) || other.plate == _this.plate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VehicleRef;
  return Object.hash(runtimeType,_this.brand,_this.model,_this.color,_this.plate);
}

@override
String toString() {
  final _this = this as VehicleRef;
  return 'VehicleRef(brand: ${_this.brand}, model: ${_this.model}, color: ${_this.color}, plate: ${_this.plate})';
}
}

abstract mixin class $VehicleRefCopyWith<$Res>  {
  factory $VehicleRefCopyWith(VehicleRef value, $Res Function(VehicleRef) _then) = _$VehicleRefCopyWithImpl;
@useResult
$Res call({
 String? brand, String? model, String? color, String? plate
});
}
class _$VehicleRefCopyWithImpl<$Res>
    implements $VehicleRefCopyWith<$Res> {
  _$VehicleRefCopyWithImpl(this._self, this._then);

  final VehicleRef _self;
  final $Res Function(VehicleRef) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? brand = freezed,Object? model = freezed,Object? color = freezed,Object? plate = freezed,}) {
  return _then(VehicleRef(
brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,plate: freezed == plate ? _self.plate : plate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

extension VehicleRefPatterns on VehicleRef {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleRef() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleRef value)  $default,){
final _that = this;
switch (_that) {
case _VehicleRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleRef value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleRef() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? brand,  String? model,  String? color,  String? plate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleRef() when $default != null:
return $default(_that.brand,_that.model,_that.color,_that.plate);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? brand,  String? model,  String? color,  String? plate)  $default,) {final _that = this;
switch (_that) {
case _VehicleRef():
return $default(_that.brand,_that.model,_that.color,_that.plate);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? brand,  String? model,  String? color,  String? plate)?  $default,) {final _that = this;
switch (_that) {
case _VehicleRef() when $default != null:
return $default(_that.brand,_that.model,_that.color,_that.plate);case _:
  return null;
}
}
}

@JsonSerializable()

class _VehicleRef extends VehicleRef {
  const _VehicleRef({this.brand, this.model, this.color, this.plate}): super._();
  factory _VehicleRef.fromJson(Map<String, dynamic> json) => _$VehicleRefFromJson(json);

@override final  String? brand;
@override final  String? model;
@override final  String? color;
@override final  String? plate;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleRefCopyWith<_VehicleRef> get copyWith => __$VehicleRefCopyWithImpl<_VehicleRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleRef&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.color, color) || other.color == color)&&(identical(other.plate, plate) || other.plate == plate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,brand,model,color,plate);
}

@override
String toString() {
    return 'VehicleRef(brand: $brand, model: $model, color: $color, plate: $plate)';
}
}

abstract mixin class _$VehicleRefCopyWith<$Res> implements $VehicleRefCopyWith<$Res> {
  factory _$VehicleRefCopyWith(_VehicleRef value, $Res Function(_VehicleRef) _then) = __$VehicleRefCopyWithImpl;
@override @useResult
$Res call({
 String? brand, String? model, String? color, String? plate
});
}
class __$VehicleRefCopyWithImpl<$Res>
    implements _$VehicleRefCopyWith<$Res> {
  __$VehicleRefCopyWithImpl(this._self, this._then);

  final _VehicleRef _self;
  final $Res Function(_VehicleRef) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? brand = freezed,Object? model = freezed,Object? color = freezed,Object? plate = freezed,}) {
  return _then(_VehicleRef(
brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,plate: freezed == plate ? _self.plate : plate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

mixin _$VehicleTypeRef {
@IntFromJson() int get id; String get nameAr;@IntFromJson() int get seatsCount;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleTypeRefCopyWith<VehicleTypeRef> get copyWith => _$VehicleTypeRefCopyWithImpl<VehicleTypeRef>(this as VehicleTypeRef, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as VehicleTypeRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleTypeRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.seatsCount, _this.seatsCount) || other.seatsCount == _this.seatsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VehicleTypeRef;
  return Object.hash(runtimeType,_this.id,_this.nameAr,_this.seatsCount);
}

@override
String toString() {
  final _this = this as VehicleTypeRef;
  return 'VehicleTypeRef(id: ${_this.id}, nameAr: ${_this.nameAr}, seatsCount: ${_this.seatsCount})';
}
}

abstract mixin class $VehicleTypeRefCopyWith<$Res>  {
  factory $VehicleTypeRefCopyWith(VehicleTypeRef value, $Res Function(VehicleTypeRef) _then) = _$VehicleTypeRefCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String nameAr,@IntFromJson() int seatsCount
});
}
class _$VehicleTypeRefCopyWithImpl<$Res>
    implements $VehicleTypeRefCopyWith<$Res> {
  _$VehicleTypeRefCopyWithImpl(this._self, this._then);

  final VehicleTypeRef _self;
  final $Res Function(VehicleTypeRef) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameAr = null,Object? seatsCount = null,}) {
  return _then(VehicleTypeRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,seatsCount: null == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

extension VehicleTypeRefPatterns on VehicleTypeRef {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleTypeRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleTypeRef() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleTypeRef value)  $default,){
final _that = this;
switch (_that) {
case _VehicleTypeRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleTypeRef value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleTypeRef() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr, @IntFromJson()  int seatsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleTypeRef() when $default != null:
return $default(_that.id,_that.nameAr,_that.seatsCount);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr, @IntFromJson()  int seatsCount)  $default,) {final _that = this;
switch (_that) {
case _VehicleTypeRef():
return $default(_that.id,_that.nameAr,_that.seatsCount);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String nameAr, @IntFromJson()  int seatsCount)?  $default,) {final _that = this;
switch (_that) {
case _VehicleTypeRef() when $default != null:
return $default(_that.id,_that.nameAr,_that.seatsCount);case _:
  return null;
}
}
}

@JsonSerializable()

class _VehicleTypeRef implements VehicleTypeRef {
  const _VehicleTypeRef({@IntFromJson() required this.id, this.nameAr = '', @IntFromJson() this.seatsCount = 4});
  factory _VehicleTypeRef.fromJson(Map<String, dynamic> json) => _$VehicleTypeRefFromJson(json);

@override@IntFromJson() final  int id;
@override@JsonKey() final  String nameAr;
@override@JsonKey()@IntFromJson() final  int seatsCount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleTypeRefCopyWith<_VehicleTypeRef> get copyWith => __$VehicleTypeRefCopyWithImpl<_VehicleTypeRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleTypeRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleTypeRef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.seatsCount, seatsCount) || other.seatsCount == seatsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameAr,seatsCount);
}

@override
String toString() {
    return 'VehicleTypeRef(id: $id, nameAr: $nameAr, seatsCount: $seatsCount)';
}
}

abstract mixin class _$VehicleTypeRefCopyWith<$Res> implements $VehicleTypeRefCopyWith<$Res> {
  factory _$VehicleTypeRefCopyWith(_VehicleTypeRef value, $Res Function(_VehicleTypeRef) _then) = __$VehicleTypeRefCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String nameAr,@IntFromJson() int seatsCount
});
}
class __$VehicleTypeRefCopyWithImpl<$Res>
    implements _$VehicleTypeRefCopyWith<$Res> {
  __$VehicleTypeRefCopyWithImpl(this._self, this._then);

  final _VehicleTypeRef _self;
  final $Res Function(_VehicleTypeRef) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameAr = null,Object? seatsCount = null,}) {
  return _then(_VehicleTypeRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,seatsCount: null == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

mixin _$TierRef {
@IntFromJson() int get id; String get nameAr;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TierRefCopyWith<TierRef> get copyWith => _$TierRefCopyWithImpl<TierRef>(this as TierRef, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as TierRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TierRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TierRef;
  return Object.hash(runtimeType,_this.id,_this.nameAr);
}

@override
String toString() {
  final _this = this as TierRef;
  return 'TierRef(id: ${_this.id}, nameAr: ${_this.nameAr})';
}
}

abstract mixin class $TierRefCopyWith<$Res>  {
  factory $TierRefCopyWith(TierRef value, $Res Function(TierRef) _then) = _$TierRefCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String nameAr
});
}
class _$TierRefCopyWithImpl<$Res>
    implements $TierRefCopyWith<$Res> {
  _$TierRefCopyWithImpl(this._self, this._then);

  final TierRef _self;
  final $Res Function(TierRef) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameAr = null,}) {
  return _then(TierRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

extension TierRefPatterns on TierRef {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TierRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TierRef() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TierRef value)  $default,){
final _that = this;
switch (_that) {
case _TierRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TierRef value)?  $default,){
final _that = this;
switch (_that) {
case _TierRef() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TierRef() when $default != null:
return $default(_that.id,_that.nameAr);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr)  $default,) {final _that = this;
switch (_that) {
case _TierRef():
return $default(_that.id,_that.nameAr);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String nameAr)?  $default,) {final _that = this;
switch (_that) {
case _TierRef() when $default != null:
return $default(_that.id,_that.nameAr);case _:
  return null;
}
}
}

@JsonSerializable()

class _TierRef implements TierRef {
  const _TierRef({@IntFromJson() required this.id, required this.nameAr});
  factory _TierRef.fromJson(Map<String, dynamic> json) => _$TierRefFromJson(json);

@override@IntFromJson() final  int id;
@override final  String nameAr;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TierRefCopyWith<_TierRef> get copyWith => __$TierRefCopyWithImpl<_TierRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TierRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TierRef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameAr);
}

@override
String toString() {
    return 'TierRef(id: $id, nameAr: $nameAr)';
}
}

abstract mixin class _$TierRefCopyWith<$Res> implements $TierRefCopyWith<$Res> {
  factory _$TierRefCopyWith(_TierRef value, $Res Function(_TierRef) _then) = __$TierRefCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String nameAr
});
}
class __$TierRefCopyWithImpl<$Res>
    implements _$TierRefCopyWith<$Res> {
  __$TierRefCopyWithImpl(this._self, this._then);

  final _TierRef _self;
  final $Res Function(_TierRef) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameAr = null,}) {
  return _then(_TierRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

// dart format on
