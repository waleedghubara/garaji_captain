// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'geo.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$GovernorateResolve {
@IntFromJson() int get governorateId; String get nameAr;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GovernorateResolveCopyWith<GovernorateResolve> get copyWith => _$GovernorateResolveCopyWithImpl<GovernorateResolve>(this as GovernorateResolve, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as GovernorateResolve;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GovernorateResolve&&(identical(other.governorateId, _this.governorateId) || other.governorateId == _this.governorateId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GovernorateResolve;
  return Object.hash(runtimeType,_this.governorateId,_this.nameAr);
}

@override
String toString() {
  final _this = this as GovernorateResolve;
  return 'GovernorateResolve(governorateId: ${_this.governorateId}, nameAr: ${_this.nameAr})';
}
}

abstract mixin class $GovernorateResolveCopyWith<$Res>  {
  factory $GovernorateResolveCopyWith(GovernorateResolve value, $Res Function(GovernorateResolve) _then) = _$GovernorateResolveCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int governorateId, String nameAr
});
}
class _$GovernorateResolveCopyWithImpl<$Res>
    implements $GovernorateResolveCopyWith<$Res> {
  _$GovernorateResolveCopyWithImpl(this._self, this._then);

  final GovernorateResolve _self;
  final $Res Function(GovernorateResolve) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? governorateId = null,Object? nameAr = null,}) {
  return _then(GovernorateResolve(
governorateId: null == governorateId ? _self.governorateId : governorateId // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

extension GovernorateResolvePatterns on GovernorateResolve {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GovernorateResolve value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GovernorateResolve() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GovernorateResolve value)  $default,){
final _that = this;
switch (_that) {
case _GovernorateResolve():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GovernorateResolve value)?  $default,){
final _that = this;
switch (_that) {
case _GovernorateResolve() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int governorateId,  String nameAr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GovernorateResolve() when $default != null:
return $default(_that.governorateId,_that.nameAr);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int governorateId,  String nameAr)  $default,) {final _that = this;
switch (_that) {
case _GovernorateResolve():
return $default(_that.governorateId,_that.nameAr);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int governorateId,  String nameAr)?  $default,) {final _that = this;
switch (_that) {
case _GovernorateResolve() when $default != null:
return $default(_that.governorateId,_that.nameAr);case _:
  return null;
}
}
}

@JsonSerializable()

class _GovernorateResolve implements GovernorateResolve {
  const _GovernorateResolve({@IntFromJson() required this.governorateId, required this.nameAr});
  factory _GovernorateResolve.fromJson(Map<String, dynamic> json) => _$GovernorateResolveFromJson(json);

@override@IntFromJson() final  int governorateId;
@override final  String nameAr;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GovernorateResolveCopyWith<_GovernorateResolve> get copyWith => __$GovernorateResolveCopyWithImpl<_GovernorateResolve>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GovernorateResolveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GovernorateResolve&&(identical(other.governorateId, governorateId) || other.governorateId == governorateId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,governorateId,nameAr);
}

@override
String toString() {
    return 'GovernorateResolve(governorateId: $governorateId, nameAr: $nameAr)';
}
}

abstract mixin class _$GovernorateResolveCopyWith<$Res> implements $GovernorateResolveCopyWith<$Res> {
  factory _$GovernorateResolveCopyWith(_GovernorateResolve value, $Res Function(_GovernorateResolve) _then) = __$GovernorateResolveCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int governorateId, String nameAr
});
}
class __$GovernorateResolveCopyWithImpl<$Res>
    implements _$GovernorateResolveCopyWith<$Res> {
  __$GovernorateResolveCopyWithImpl(this._self, this._then);

  final _GovernorateResolve _self;
  final $Res Function(_GovernorateResolve) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? governorateId = null,Object? nameAr = null,}) {
  return _then(_GovernorateResolve(
governorateId: null == governorateId ? _self.governorateId : governorateId // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

mixin _$ReverseGeocode {
 String get address;@NullableIntFromJson() int? get governorateId; String? get nameAr;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReverseGeocodeCopyWith<ReverseGeocode> get copyWith => _$ReverseGeocodeCopyWithImpl<ReverseGeocode>(this as ReverseGeocode, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as ReverseGeocode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReverseGeocode&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.governorateId, _this.governorateId) || other.governorateId == _this.governorateId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReverseGeocode;
  return Object.hash(runtimeType,_this.address,_this.governorateId,_this.nameAr);
}

@override
String toString() {
  final _this = this as ReverseGeocode;
  return 'ReverseGeocode(address: ${_this.address}, governorateId: ${_this.governorateId}, nameAr: ${_this.nameAr})';
}
}

abstract mixin class $ReverseGeocodeCopyWith<$Res>  {
  factory $ReverseGeocodeCopyWith(ReverseGeocode value, $Res Function(ReverseGeocode) _then) = _$ReverseGeocodeCopyWithImpl;
@useResult
$Res call({
 String address,@NullableIntFromJson() int? governorateId, String? nameAr
});
}
class _$ReverseGeocodeCopyWithImpl<$Res>
    implements $ReverseGeocodeCopyWith<$Res> {
  _$ReverseGeocodeCopyWithImpl(this._self, this._then);

  final ReverseGeocode _self;
  final $Res Function(ReverseGeocode) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? address = null,Object? governorateId = freezed,Object? nameAr = freezed,}) {
  return _then(ReverseGeocode(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,governorateId: freezed == governorateId ? _self.governorateId : governorateId // ignore: cast_nullable_to_non_nullable
as int?,nameAr: freezed == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

extension ReverseGeocodePatterns on ReverseGeocode {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReverseGeocode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReverseGeocode() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReverseGeocode value)  $default,){
final _that = this;
switch (_that) {
case _ReverseGeocode():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReverseGeocode value)?  $default,){
final _that = this;
switch (_that) {
case _ReverseGeocode() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String address, @NullableIntFromJson()  int? governorateId,  String? nameAr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReverseGeocode() when $default != null:
return $default(_that.address,_that.governorateId,_that.nameAr);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String address, @NullableIntFromJson()  int? governorateId,  String? nameAr)  $default,) {final _that = this;
switch (_that) {
case _ReverseGeocode():
return $default(_that.address,_that.governorateId,_that.nameAr);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String address, @NullableIntFromJson()  int? governorateId,  String? nameAr)?  $default,) {final _that = this;
switch (_that) {
case _ReverseGeocode() when $default != null:
return $default(_that.address,_that.governorateId,_that.nameAr);case _:
  return null;
}
}
}

@JsonSerializable()

class _ReverseGeocode extends ReverseGeocode {
  const _ReverseGeocode({this.address = '', @NullableIntFromJson() this.governorateId, this.nameAr}): super._();
  factory _ReverseGeocode.fromJson(Map<String, dynamic> json) => _$ReverseGeocodeFromJson(json);

@override@JsonKey() final  String address;
@override@NullableIntFromJson() final  int? governorateId;
@override final  String? nameAr;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReverseGeocodeCopyWith<_ReverseGeocode> get copyWith => __$ReverseGeocodeCopyWithImpl<_ReverseGeocode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReverseGeocodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReverseGeocode&&(identical(other.address, address) || other.address == address)&&(identical(other.governorateId, governorateId) || other.governorateId == governorateId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,address,governorateId,nameAr);
}

@override
String toString() {
    return 'ReverseGeocode(address: $address, governorateId: $governorateId, nameAr: $nameAr)';
}
}

abstract mixin class _$ReverseGeocodeCopyWith<$Res> implements $ReverseGeocodeCopyWith<$Res> {
  factory _$ReverseGeocodeCopyWith(_ReverseGeocode value, $Res Function(_ReverseGeocode) _then) = __$ReverseGeocodeCopyWithImpl;
@override @useResult
$Res call({
 String address,@NullableIntFromJson() int? governorateId, String? nameAr
});
}
class __$ReverseGeocodeCopyWithImpl<$Res>
    implements _$ReverseGeocodeCopyWith<$Res> {
  __$ReverseGeocodeCopyWithImpl(this._self, this._then);

  final _ReverseGeocode _self;
  final $Res Function(_ReverseGeocode) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? address = null,Object? governorateId = freezed,Object? nameAr = freezed,}) {
  return _then(_ReverseGeocode(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,governorateId: freezed == governorateId ? _self.governorateId : governorateId // ignore: cast_nullable_to_non_nullable
as int?,nameAr: freezed == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

mixin _$PlaceResult {
 String get name; String get address;@NumFromJson() double get lat;@NumFromJson() double get lng;@NullableIntFromJson() int? get governorateId;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceResultCopyWith<PlaceResult> get copyWith => _$PlaceResultCopyWithImpl<PlaceResult>(this as PlaceResult, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as PlaceResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceResult&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.governorateId, _this.governorateId) || other.governorateId == _this.governorateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaceResult;
  return Object.hash(runtimeType,_this.name,_this.address,_this.lat,_this.lng,_this.governorateId);
}

@override
String toString() {
  final _this = this as PlaceResult;
  return 'PlaceResult(name: ${_this.name}, address: ${_this.address}, lat: ${_this.lat}, lng: ${_this.lng}, governorateId: ${_this.governorateId})';
}
}

abstract mixin class $PlaceResultCopyWith<$Res>  {
  factory $PlaceResultCopyWith(PlaceResult value, $Res Function(PlaceResult) _then) = _$PlaceResultCopyWithImpl;
@useResult
$Res call({
 String name, String address,@NumFromJson() double lat,@NumFromJson() double lng,@NullableIntFromJson() int? governorateId
});
}
class _$PlaceResultCopyWithImpl<$Res>
    implements $PlaceResultCopyWith<$Res> {
  _$PlaceResultCopyWithImpl(this._self, this._then);

  final PlaceResult _self;
  final $Res Function(PlaceResult) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? address = null,Object? lat = null,Object? lng = null,Object? governorateId = freezed,}) {
  return _then(PlaceResult(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,governorateId: freezed == governorateId ? _self.governorateId : governorateId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

extension PlaceResultPatterns on PlaceResult {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceResult() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceResult value)  $default,){
final _that = this;
switch (_that) {
case _PlaceResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceResult value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceResult() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String address, @NumFromJson()  double lat, @NumFromJson()  double lng, @NullableIntFromJson()  int? governorateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceResult() when $default != null:
return $default(_that.name,_that.address,_that.lat,_that.lng,_that.governorateId);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String address, @NumFromJson()  double lat, @NumFromJson()  double lng, @NullableIntFromJson()  int? governorateId)  $default,) {final _that = this;
switch (_that) {
case _PlaceResult():
return $default(_that.name,_that.address,_that.lat,_that.lng,_that.governorateId);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String address, @NumFromJson()  double lat, @NumFromJson()  double lng, @NullableIntFromJson()  int? governorateId)?  $default,) {final _that = this;
switch (_that) {
case _PlaceResult() when $default != null:
return $default(_that.name,_that.address,_that.lat,_that.lng,_that.governorateId);case _:
  return null;
}
}
}

@JsonSerializable()

class _PlaceResult implements PlaceResult {
  const _PlaceResult({required this.name, this.address = '', @NumFromJson() required this.lat, @NumFromJson() required this.lng, @NullableIntFromJson() this.governorateId});
  factory _PlaceResult.fromJson(Map<String, dynamic> json) => _$PlaceResultFromJson(json);

@override final  String name;
@override@JsonKey() final  String address;
@override@NumFromJson() final  double lat;
@override@NumFromJson() final  double lng;
@override@NullableIntFromJson() final  int? governorateId;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceResultCopyWith<_PlaceResult> get copyWith => __$PlaceResultCopyWithImpl<_PlaceResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceResult&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.governorateId, governorateId) || other.governorateId == governorateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,address,lat,lng,governorateId);
}

@override
String toString() {
    return 'PlaceResult(name: $name, address: $address, lat: $lat, lng: $lng, governorateId: $governorateId)';
}
}

abstract mixin class _$PlaceResultCopyWith<$Res> implements $PlaceResultCopyWith<$Res> {
  factory _$PlaceResultCopyWith(_PlaceResult value, $Res Function(_PlaceResult) _then) = __$PlaceResultCopyWithImpl;
@override @useResult
$Res call({
 String name, String address,@NumFromJson() double lat,@NumFromJson() double lng,@NullableIntFromJson() int? governorateId
});
}
class __$PlaceResultCopyWithImpl<$Res>
    implements _$PlaceResultCopyWith<$Res> {
  __$PlaceResultCopyWithImpl(this._self, this._then);

  final _PlaceResult _self;
  final $Res Function(_PlaceResult) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? address = null,Object? lat = null,Object? lng = null,Object? governorateId = freezed,}) {
  return _then(_PlaceResult(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,governorateId: freezed == governorateId ? _self.governorateId : governorateId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
}

// dart format on
