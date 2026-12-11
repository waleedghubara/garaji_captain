// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$Governorate {
@IntFromJson() int get id; String get nameAr; String get nameEn;@NullableNumFromJson() double? get centerLat;@NullableNumFromJson() double? get centerLng;@BoolFromJson() bool get isActive;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GovernorateCopyWith<Governorate> get copyWith => _$GovernorateCopyWithImpl<Governorate>(this as Governorate, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as Governorate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Governorate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.centerLat, _this.centerLat) || other.centerLat == _this.centerLat)&&(identical(other.centerLng, _this.centerLng) || other.centerLng == _this.centerLng)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Governorate;
  return Object.hash(runtimeType,_this.id,_this.nameAr,_this.nameEn,_this.centerLat,_this.centerLng,_this.isActive);
}

@override
String toString() {
  final _this = this as Governorate;
  return 'Governorate(id: ${_this.id}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, centerLat: ${_this.centerLat}, centerLng: ${_this.centerLng}, isActive: ${_this.isActive})';
}
}

abstract mixin class $GovernorateCopyWith<$Res>  {
  factory $GovernorateCopyWith(Governorate value, $Res Function(Governorate) _then) = _$GovernorateCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String nameAr, String nameEn,@NullableNumFromJson() double? centerLat,@NullableNumFromJson() double? centerLng,@BoolFromJson() bool isActive
});
}
class _$GovernorateCopyWithImpl<$Res>
    implements $GovernorateCopyWith<$Res> {
  _$GovernorateCopyWithImpl(this._self, this._then);

  final Governorate _self;
  final $Res Function(Governorate) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = null,Object? centerLat = freezed,Object? centerLng = freezed,Object? isActive = null,}) {
  return _then(Governorate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,centerLat: freezed == centerLat ? _self.centerLat : centerLat // ignore: cast_nullable_to_non_nullable
as double?,centerLng: freezed == centerLng ? _self.centerLng : centerLng // ignore: cast_nullable_to_non_nullable
as double?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

extension GovernoratePatterns on Governorate {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Governorate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Governorate() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Governorate value)  $default,){
final _that = this;
switch (_that) {
case _Governorate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Governorate value)?  $default,){
final _that = this;
switch (_that) {
case _Governorate() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr,  String nameEn, @NullableNumFromJson()  double? centerLat, @NullableNumFromJson()  double? centerLng, @BoolFromJson()  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Governorate() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.centerLat,_that.centerLng,_that.isActive);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr,  String nameEn, @NullableNumFromJson()  double? centerLat, @NullableNumFromJson()  double? centerLng, @BoolFromJson()  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _Governorate():
return $default(_that.id,_that.nameAr,_that.nameEn,_that.centerLat,_that.centerLng,_that.isActive);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String nameAr,  String nameEn, @NullableNumFromJson()  double? centerLat, @NullableNumFromJson()  double? centerLng, @BoolFromJson()  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _Governorate() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.centerLat,_that.centerLng,_that.isActive);case _:
  return null;
}
}
}

@JsonSerializable()

class _Governorate implements Governorate {
  const _Governorate({@IntFromJson() required this.id, required this.nameAr, this.nameEn = '', @NullableNumFromJson() this.centerLat, @NullableNumFromJson() this.centerLng, @BoolFromJson() this.isActive = true});
  factory _Governorate.fromJson(Map<String, dynamic> json) => _$GovernorateFromJson(json);

@override@IntFromJson() final  int id;
@override final  String nameAr;
@override@JsonKey() final  String nameEn;
@override@NullableNumFromJson() final  double? centerLat;
@override@NullableNumFromJson() final  double? centerLng;
@override@JsonKey()@BoolFromJson() final  bool isActive;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GovernorateCopyWith<_Governorate> get copyWith => __$GovernorateCopyWithImpl<_Governorate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GovernorateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Governorate&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.centerLat, centerLat) || other.centerLat == centerLat)&&(identical(other.centerLng, centerLng) || other.centerLng == centerLng)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameAr,nameEn,centerLat,centerLng,isActive);
}

@override
String toString() {
    return 'Governorate(id: $id, nameAr: $nameAr, nameEn: $nameEn, centerLat: $centerLat, centerLng: $centerLng, isActive: $isActive)';
}
}

abstract mixin class _$GovernorateCopyWith<$Res> implements $GovernorateCopyWith<$Res> {
  factory _$GovernorateCopyWith(_Governorate value, $Res Function(_Governorate) _then) = __$GovernorateCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String nameAr, String nameEn,@NullableNumFromJson() double? centerLat,@NullableNumFromJson() double? centerLng,@BoolFromJson() bool isActive
});
}
class __$GovernorateCopyWithImpl<$Res>
    implements _$GovernorateCopyWith<$Res> {
  __$GovernorateCopyWithImpl(this._self, this._then);

  final _Governorate _self;
  final $Res Function(_Governorate) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = null,Object? centerLat = freezed,Object? centerLng = freezed,Object? isActive = null,}) {
  return _then(_Governorate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,centerLat: freezed == centerLat ? _self.centerLat : centerLat // ignore: cast_nullable_to_non_nullable
as double?,centerLng: freezed == centerLng ? _self.centerLng : centerLng // ignore: cast_nullable_to_non_nullable
as double?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

mixin _$VehicleType {
@IntFromJson() int get id; String get nameAr; String? get nameEn;@IntFromJson() int get seatsCount; String? get icon;
 String? get imageUrl;@BoolFromJson() bool get isActive;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleTypeCopyWith<VehicleType> get copyWith => _$VehicleTypeCopyWithImpl<VehicleType>(this as VehicleType, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as VehicleType;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleType&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.seatsCount, _this.seatsCount) || other.seatsCount == _this.seatsCount)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VehicleType;
  return Object.hash(runtimeType,_this.id,_this.nameAr,_this.nameEn,_this.seatsCount,_this.icon,_this.imageUrl,_this.isActive);
}

@override
String toString() {
  final _this = this as VehicleType;
  return 'VehicleType(id: ${_this.id}, nameAr: ${_this.nameAr}, nameEn: ${_this.nameEn}, seatsCount: ${_this.seatsCount}, icon: ${_this.icon}, imageUrl: ${_this.imageUrl}, isActive: ${_this.isActive})';
}
}

abstract mixin class $VehicleTypeCopyWith<$Res>  {
  factory $VehicleTypeCopyWith(VehicleType value, $Res Function(VehicleType) _then) = _$VehicleTypeCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String nameAr, String? nameEn,@IntFromJson() int seatsCount, String? icon, String? imageUrl,@BoolFromJson() bool isActive
});
}
class _$VehicleTypeCopyWithImpl<$Res>
    implements $VehicleTypeCopyWith<$Res> {
  _$VehicleTypeCopyWithImpl(this._self, this._then);

  final VehicleType _self;
  final $Res Function(VehicleType) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = freezed,Object? seatsCount = null,Object? icon = freezed,Object? imageUrl = freezed,Object? isActive = null,}) {
  return _then(VehicleType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,seatsCount: null == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

extension VehicleTypePatterns on VehicleType {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleType() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleType value)  $default,){
final _that = this;
switch (_that) {
case _VehicleType():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleType value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleType() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr,  String? nameEn, @IntFromJson()  int seatsCount,  String? icon,  String? imageUrl, @BoolFromJson()  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleType() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.seatsCount,_that.icon,_that.imageUrl,_that.isActive);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String nameAr,  String? nameEn, @IntFromJson()  int seatsCount,  String? icon,  String? imageUrl, @BoolFromJson()  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _VehicleType():
return $default(_that.id,_that.nameAr,_that.nameEn,_that.seatsCount,_that.icon,_that.imageUrl,_that.isActive);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String nameAr,  String? nameEn, @IntFromJson()  int seatsCount,  String? icon,  String? imageUrl, @BoolFromJson()  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _VehicleType() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.seatsCount,_that.icon,_that.imageUrl,_that.isActive);case _:
  return null;
}
}
}

@JsonSerializable()

class _VehicleType extends VehicleType {
  const _VehicleType({@IntFromJson() required this.id, required this.nameAr, this.nameEn, @IntFromJson() this.seatsCount = 4, this.icon, this.imageUrl, @BoolFromJson() this.isActive = true}): super._();
  factory _VehicleType.fromJson(Map<String, dynamic> json) => _$VehicleTypeFromJson(json);

@override@IntFromJson() final  int id;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey()@IntFromJson() final  int seatsCount;
@override final  String? icon;
@override final  String? imageUrl;
@override@JsonKey()@BoolFromJson() final  bool isActive;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleTypeCopyWith<_VehicleType> get copyWith => __$VehicleTypeCopyWithImpl<_VehicleType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VehicleTypeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleType&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.seatsCount, seatsCount) || other.seatsCount == seatsCount)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameAr,nameEn,seatsCount,icon,imageUrl,isActive);
}

@override
String toString() {
    return 'VehicleType(id: $id, nameAr: $nameAr, nameEn: $nameEn, seatsCount: $seatsCount, icon: $icon, imageUrl: $imageUrl, isActive: $isActive)';
}
}

abstract mixin class _$VehicleTypeCopyWith<$Res> implements $VehicleTypeCopyWith<$Res> {
  factory _$VehicleTypeCopyWith(_VehicleType value, $Res Function(_VehicleType) _then) = __$VehicleTypeCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String nameAr, String? nameEn,@IntFromJson() int seatsCount, String? icon, String? imageUrl,@BoolFromJson() bool isActive
});
}
class __$VehicleTypeCopyWithImpl<$Res>
    implements _$VehicleTypeCopyWith<$Res> {
  __$VehicleTypeCopyWithImpl(this._self, this._then);

  final _VehicleType _self;
  final $Res Function(_VehicleType) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = freezed,Object? seatsCount = null,Object? icon = freezed,Object? imageUrl = freezed,Object? isActive = null,}) {
  return _then(_VehicleType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,seatsCount: null == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

mixin _$MapBounds {
@NumFromJson() double get south;@NumFromJson() double get west;@NumFromJson() double get north;@NumFromJson() double get east;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapBoundsCopyWith<MapBounds> get copyWith => _$MapBoundsCopyWithImpl<MapBounds>(this as MapBounds, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as MapBounds;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapBounds&&(identical(other.south, _this.south) || other.south == _this.south)&&(identical(other.west, _this.west) || other.west == _this.west)&&(identical(other.north, _this.north) || other.north == _this.north)&&(identical(other.east, _this.east) || other.east == _this.east));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MapBounds;
  return Object.hash(runtimeType,_this.south,_this.west,_this.north,_this.east);
}

@override
String toString() {
  final _this = this as MapBounds;
  return 'MapBounds(south: ${_this.south}, west: ${_this.west}, north: ${_this.north}, east: ${_this.east})';
}
}

abstract mixin class $MapBoundsCopyWith<$Res>  {
  factory $MapBoundsCopyWith(MapBounds value, $Res Function(MapBounds) _then) = _$MapBoundsCopyWithImpl;
@useResult
$Res call({
@NumFromJson() double south,@NumFromJson() double west,@NumFromJson() double north,@NumFromJson() double east
});
}
class _$MapBoundsCopyWithImpl<$Res>
    implements $MapBoundsCopyWith<$Res> {
  _$MapBoundsCopyWithImpl(this._self, this._then);

  final MapBounds _self;
  final $Res Function(MapBounds) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? south = null,Object? west = null,Object? north = null,Object? east = null,}) {
  return _then(MapBounds(
south: null == south ? _self.south : south // ignore: cast_nullable_to_non_nullable
as double,west: null == west ? _self.west : west // ignore: cast_nullable_to_non_nullable
as double,north: null == north ? _self.north : north // ignore: cast_nullable_to_non_nullable
as double,east: null == east ? _self.east : east // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
}

extension MapBoundsPatterns on MapBounds {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapBounds value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapBounds() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapBounds value)  $default,){
final _that = this;
switch (_that) {
case _MapBounds():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapBounds value)?  $default,){
final _that = this;
switch (_that) {
case _MapBounds() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@NumFromJson()  double south, @NumFromJson()  double west, @NumFromJson()  double north, @NumFromJson()  double east)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapBounds() when $default != null:
return $default(_that.south,_that.west,_that.north,_that.east);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@NumFromJson()  double south, @NumFromJson()  double west, @NumFromJson()  double north, @NumFromJson()  double east)  $default,) {final _that = this;
switch (_that) {
case _MapBounds():
return $default(_that.south,_that.west,_that.north,_that.east);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@NumFromJson()  double south, @NumFromJson()  double west, @NumFromJson()  double north, @NumFromJson()  double east)?  $default,) {final _that = this;
switch (_that) {
case _MapBounds() when $default != null:
return $default(_that.south,_that.west,_that.north,_that.east);case _:
  return null;
}
}
}

@JsonSerializable()

class _MapBounds implements MapBounds {
  const _MapBounds({@NumFromJson() required this.south, @NumFromJson() required this.west, @NumFromJson() required this.north, @NumFromJson() required this.east});
  factory _MapBounds.fromJson(Map<String, dynamic> json) => _$MapBoundsFromJson(json);

@override@NumFromJson() final  double south;
@override@NumFromJson() final  double west;
@override@NumFromJson() final  double north;
@override@NumFromJson() final  double east;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapBoundsCopyWith<_MapBounds> get copyWith => __$MapBoundsCopyWithImpl<_MapBounds>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MapBoundsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapBounds&&(identical(other.south, south) || other.south == south)&&(identical(other.west, west) || other.west == west)&&(identical(other.north, north) || other.north == north)&&(identical(other.east, east) || other.east == east));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,south,west,north,east);
}

@override
String toString() {
    return 'MapBounds(south: $south, west: $west, north: $north, east: $east)';
}
}

abstract mixin class _$MapBoundsCopyWith<$Res> implements $MapBoundsCopyWith<$Res> {
  factory _$MapBoundsCopyWith(_MapBounds value, $Res Function(_MapBounds) _then) = __$MapBoundsCopyWithImpl;
@override @useResult
$Res call({
@NumFromJson() double south,@NumFromJson() double west,@NumFromJson() double north,@NumFromJson() double east
});
}
class __$MapBoundsCopyWithImpl<$Res>
    implements _$MapBoundsCopyWith<$Res> {
  __$MapBoundsCopyWithImpl(this._self, this._then);

  final _MapBounds _self;
  final $Res Function(_MapBounds) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? south = null,Object? west = null,Object? north = null,Object? east = null,}) {
  return _then(_MapBounds(
south: null == south ? _self.south : south // ignore: cast_nullable_to_non_nullable
as double,west: null == west ? _self.west : west // ignore: cast_nullable_to_non_nullable
as double,north: null == north ? _self.north : north // ignore: cast_nullable_to_non_nullable
as double,east: null == east ? _self.east : east // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
}

mixin _$MapConfig {
 String get tileUrl; String get attribution;@IntFromJson() int get minZoom;@IntFromJson() int get maxZoom; MapBounds? get iraqBounds;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapConfigCopyWith<MapConfig> get copyWith => _$MapConfigCopyWithImpl<MapConfig>(this as MapConfig, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as MapConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapConfig&&(identical(other.tileUrl, _this.tileUrl) || other.tileUrl == _this.tileUrl)&&(identical(other.attribution, _this.attribution) || other.attribution == _this.attribution)&&(identical(other.minZoom, _this.minZoom) || other.minZoom == _this.minZoom)&&(identical(other.maxZoom, _this.maxZoom) || other.maxZoom == _this.maxZoom)&&(identical(other.iraqBounds, _this.iraqBounds) || other.iraqBounds == _this.iraqBounds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MapConfig;
  return Object.hash(runtimeType,_this.tileUrl,_this.attribution,_this.minZoom,_this.maxZoom,_this.iraqBounds);
}

@override
String toString() {
  final _this = this as MapConfig;
  return 'MapConfig(tileUrl: ${_this.tileUrl}, attribution: ${_this.attribution}, minZoom: ${_this.minZoom}, maxZoom: ${_this.maxZoom}, iraqBounds: ${_this.iraqBounds})';
}
}

abstract mixin class $MapConfigCopyWith<$Res>  {
  factory $MapConfigCopyWith(MapConfig value, $Res Function(MapConfig) _then) = _$MapConfigCopyWithImpl;
@useResult
$Res call({
 String tileUrl, String attribution,@IntFromJson() int minZoom,@IntFromJson() int maxZoom, MapBounds? iraqBounds
});

$MapBoundsCopyWith<$Res>? get iraqBounds;
}
class _$MapConfigCopyWithImpl<$Res>
    implements $MapConfigCopyWith<$Res> {
  _$MapConfigCopyWithImpl(this._self, this._then);

  final MapConfig _self;
  final $Res Function(MapConfig) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? tileUrl = null,Object? attribution = null,Object? minZoom = null,Object? maxZoom = null,Object? iraqBounds = freezed,}) {
  return _then(MapConfig(
tileUrl: null == tileUrl ? _self.tileUrl : tileUrl // ignore: cast_nullable_to_non_nullable
as String,attribution: null == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as String,minZoom: null == minZoom ? _self.minZoom : minZoom // ignore: cast_nullable_to_non_nullable
as int,maxZoom: null == maxZoom ? _self.maxZoom : maxZoom // ignore: cast_nullable_to_non_nullable
as int,iraqBounds: freezed == iraqBounds ? _self.iraqBounds : iraqBounds // ignore: cast_nullable_to_non_nullable
as MapBounds?,
  ));
}
@override
@pragma('vm:prefer-inline')
$MapBoundsCopyWith<$Res>? get iraqBounds {
    if (_self.iraqBounds == null) {
    return null;
  }

  return $MapBoundsCopyWith<$Res>(_self.iraqBounds!, (value) {
    return _then(_self.copyWith(iraqBounds: value));
  });
}
}

extension MapConfigPatterns on MapConfig {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapConfig() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapConfig value)  $default,){
final _that = this;
switch (_that) {
case _MapConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapConfig value)?  $default,){
final _that = this;
switch (_that) {
case _MapConfig() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tileUrl,  String attribution, @IntFromJson()  int minZoom, @IntFromJson()  int maxZoom,  MapBounds? iraqBounds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapConfig() when $default != null:
return $default(_that.tileUrl,_that.attribution,_that.minZoom,_that.maxZoom,_that.iraqBounds);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tileUrl,  String attribution, @IntFromJson()  int minZoom, @IntFromJson()  int maxZoom,  MapBounds? iraqBounds)  $default,) {final _that = this;
switch (_that) {
case _MapConfig():
return $default(_that.tileUrl,_that.attribution,_that.minZoom,_that.maxZoom,_that.iraqBounds);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tileUrl,  String attribution, @IntFromJson()  int minZoom, @IntFromJson()  int maxZoom,  MapBounds? iraqBounds)?  $default,) {final _that = this;
switch (_that) {
case _MapConfig() when $default != null:
return $default(_that.tileUrl,_that.attribution,_that.minZoom,_that.maxZoom,_that.iraqBounds);case _:
  return null;
}
}
}

@JsonSerializable()

class _MapConfig implements MapConfig {
  const _MapConfig({required this.tileUrl, this.attribution = '© OpenStreetMap contributors', @IntFromJson() this.minZoom = 5, @IntFromJson() this.maxZoom = 18, this.iraqBounds});
  factory _MapConfig.fromJson(Map<String, dynamic> json) => _$MapConfigFromJson(json);

@override final  String tileUrl;
@override@JsonKey() final  String attribution;
@override@JsonKey()@IntFromJson() final  int minZoom;
@override@JsonKey()@IntFromJson() final  int maxZoom;
@override final  MapBounds? iraqBounds;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapConfigCopyWith<_MapConfig> get copyWith => __$MapConfigCopyWithImpl<_MapConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MapConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapConfig&&(identical(other.tileUrl, tileUrl) || other.tileUrl == tileUrl)&&(identical(other.attribution, attribution) || other.attribution == attribution)&&(identical(other.minZoom, minZoom) || other.minZoom == minZoom)&&(identical(other.maxZoom, maxZoom) || other.maxZoom == maxZoom)&&(identical(other.iraqBounds, iraqBounds) || other.iraqBounds == iraqBounds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tileUrl,attribution,minZoom,maxZoom,iraqBounds);
}

@override
String toString() {
    return 'MapConfig(tileUrl: $tileUrl, attribution: $attribution, minZoom: $minZoom, maxZoom: $maxZoom, iraqBounds: $iraqBounds)';
}
}

abstract mixin class _$MapConfigCopyWith<$Res> implements $MapConfigCopyWith<$Res> {
  factory _$MapConfigCopyWith(_MapConfig value, $Res Function(_MapConfig) _then) = __$MapConfigCopyWithImpl;
@override @useResult
$Res call({
 String tileUrl, String attribution,@IntFromJson() int minZoom,@IntFromJson() int maxZoom, MapBounds? iraqBounds
});

@override $MapBoundsCopyWith<$Res>? get iraqBounds;
}
class __$MapConfigCopyWithImpl<$Res>
    implements _$MapConfigCopyWith<$Res> {
  __$MapConfigCopyWithImpl(this._self, this._then);

  final _MapConfig _self;
  final $Res Function(_MapConfig) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? tileUrl = null,Object? attribution = null,Object? minZoom = null,Object? maxZoom = null,Object? iraqBounds = freezed,}) {
  return _then(_MapConfig(
tileUrl: null == tileUrl ? _self.tileUrl : tileUrl // ignore: cast_nullable_to_non_nullable
as String,attribution: null == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as String,minZoom: null == minZoom ? _self.minZoom : minZoom // ignore: cast_nullable_to_non_nullable
as int,maxZoom: null == maxZoom ? _self.maxZoom : maxZoom // ignore: cast_nullable_to_non_nullable
as int,iraqBounds: freezed == iraqBounds ? _self.iraqBounds : iraqBounds // ignore: cast_nullable_to_non_nullable
as MapBounds?,
  ));
}

@override
@pragma('vm:prefer-inline')
$MapBoundsCopyWith<$Res>? get iraqBounds {
    if (_self.iraqBounds == null) {
    return null;
  }

  return $MapBoundsCopyWith<$Res>(_self.iraqBounds!, (value) {
    return _then(_self.copyWith(iraqBounds: value));
  });
}
}

mixin _$FeatureFlags {
@BoolFromJson() bool get mail;@BoolFromJson() bool get chat;@BoolFromJson() bool get scheduled;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeatureFlagsCopyWith<FeatureFlags> get copyWith => _$FeatureFlagsCopyWithImpl<FeatureFlags>(this as FeatureFlags, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as FeatureFlags;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeatureFlags&&(identical(other.mail, _this.mail) || other.mail == _this.mail)&&(identical(other.chat, _this.chat) || other.chat == _this.chat)&&(identical(other.scheduled, _this.scheduled) || other.scheduled == _this.scheduled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeatureFlags;
  return Object.hash(runtimeType,_this.mail,_this.chat,_this.scheduled);
}

@override
String toString() {
  final _this = this as FeatureFlags;
  return 'FeatureFlags(mail: ${_this.mail}, chat: ${_this.chat}, scheduled: ${_this.scheduled})';
}
}

abstract mixin class $FeatureFlagsCopyWith<$Res>  {
  factory $FeatureFlagsCopyWith(FeatureFlags value, $Res Function(FeatureFlags) _then) = _$FeatureFlagsCopyWithImpl;
@useResult
$Res call({
@BoolFromJson() bool mail,@BoolFromJson() bool chat,@BoolFromJson() bool scheduled
});
}
class _$FeatureFlagsCopyWithImpl<$Res>
    implements $FeatureFlagsCopyWith<$Res> {
  _$FeatureFlagsCopyWithImpl(this._self, this._then);

  final FeatureFlags _self;
  final $Res Function(FeatureFlags) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? mail = null,Object? chat = null,Object? scheduled = null,}) {
  return _then(FeatureFlags(
mail: null == mail ? _self.mail : mail // ignore: cast_nullable_to_non_nullable
as bool,chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as bool,scheduled: null == scheduled ? _self.scheduled : scheduled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

extension FeatureFlagsPatterns on FeatureFlags {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeatureFlags value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeatureFlags() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeatureFlags value)  $default,){
final _that = this;
switch (_that) {
case _FeatureFlags():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeatureFlags value)?  $default,){
final _that = this;
switch (_that) {
case _FeatureFlags() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@BoolFromJson()  bool mail, @BoolFromJson()  bool chat, @BoolFromJson()  bool scheduled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeatureFlags() when $default != null:
return $default(_that.mail,_that.chat,_that.scheduled);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@BoolFromJson()  bool mail, @BoolFromJson()  bool chat, @BoolFromJson()  bool scheduled)  $default,) {final _that = this;
switch (_that) {
case _FeatureFlags():
return $default(_that.mail,_that.chat,_that.scheduled);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@BoolFromJson()  bool mail, @BoolFromJson()  bool chat, @BoolFromJson()  bool scheduled)?  $default,) {final _that = this;
switch (_that) {
case _FeatureFlags() when $default != null:
return $default(_that.mail,_that.chat,_that.scheduled);case _:
  return null;
}
}
}

@JsonSerializable()

class _FeatureFlags implements FeatureFlags {
  const _FeatureFlags({@BoolFromJson() this.mail = false, @BoolFromJson() this.chat = true, @BoolFromJson() this.scheduled = true});
  factory _FeatureFlags.fromJson(Map<String, dynamic> json) => _$FeatureFlagsFromJson(json);

@override@JsonKey()@BoolFromJson() final  bool mail;
@override@JsonKey()@BoolFromJson() final  bool chat;
@override@JsonKey()@BoolFromJson() final  bool scheduled;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeatureFlagsCopyWith<_FeatureFlags> get copyWith => __$FeatureFlagsCopyWithImpl<_FeatureFlags>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeatureFlagsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeatureFlags&&(identical(other.mail, mail) || other.mail == mail)&&(identical(other.chat, chat) || other.chat == chat)&&(identical(other.scheduled, scheduled) || other.scheduled == scheduled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mail,chat,scheduled);
}

@override
String toString() {
    return 'FeatureFlags(mail: $mail, chat: $chat, scheduled: $scheduled)';
}
}

abstract mixin class _$FeatureFlagsCopyWith<$Res> implements $FeatureFlagsCopyWith<$Res> {
  factory _$FeatureFlagsCopyWith(_FeatureFlags value, $Res Function(_FeatureFlags) _then) = __$FeatureFlagsCopyWithImpl;
@override @useResult
$Res call({
@BoolFromJson() bool mail,@BoolFromJson() bool chat,@BoolFromJson() bool scheduled
});
}
class __$FeatureFlagsCopyWithImpl<$Res>
    implements _$FeatureFlagsCopyWith<$Res> {
  __$FeatureFlagsCopyWithImpl(this._self, this._then);

  final _FeatureFlags _self;
  final $Res Function(_FeatureFlags) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? mail = null,Object? chat = null,Object? scheduled = null,}) {
  return _then(_FeatureFlags(
mail: null == mail ? _self.mail : mail // ignore: cast_nullable_to_non_nullable
as bool,chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as bool,scheduled: null == scheduled ? _self.scheduled : scheduled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

mixin _$QuickReply {
 String get key; String get textAr;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuickReplyCopyWith<QuickReply> get copyWith => _$QuickReplyCopyWithImpl<QuickReply>(this as QuickReply, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as QuickReply;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuickReply&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.textAr, _this.textAr) || other.textAr == _this.textAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuickReply;
  return Object.hash(runtimeType,_this.key,_this.textAr);
}

@override
String toString() {
  final _this = this as QuickReply;
  return 'QuickReply(key: ${_this.key}, textAr: ${_this.textAr})';
}
}

abstract mixin class $QuickReplyCopyWith<$Res>  {
  factory $QuickReplyCopyWith(QuickReply value, $Res Function(QuickReply) _then) = _$QuickReplyCopyWithImpl;
@useResult
$Res call({
 String key, String textAr
});
}
class _$QuickReplyCopyWithImpl<$Res>
    implements $QuickReplyCopyWith<$Res> {
  _$QuickReplyCopyWithImpl(this._self, this._then);

  final QuickReply _self;
  final $Res Function(QuickReply) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? textAr = null,}) {
  return _then(QuickReply(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,textAr: null == textAr ? _self.textAr : textAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

extension QuickReplyPatterns on QuickReply {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuickReply value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuickReply() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuickReply value)  $default,){
final _that = this;
switch (_that) {
case _QuickReply():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuickReply value)?  $default,){
final _that = this;
switch (_that) {
case _QuickReply() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String textAr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuickReply() when $default != null:
return $default(_that.key,_that.textAr);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String textAr)  $default,) {final _that = this;
switch (_that) {
case _QuickReply():
return $default(_that.key,_that.textAr);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String textAr)?  $default,) {final _that = this;
switch (_that) {
case _QuickReply() when $default != null:
return $default(_that.key,_that.textAr);case _:
  return null;
}
}
}

@JsonSerializable()

class _QuickReply implements QuickReply {
  const _QuickReply({required this.key, required this.textAr});
  factory _QuickReply.fromJson(Map<String, dynamic> json) => _$QuickReplyFromJson(json);

@override final  String key;
@override final  String textAr;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuickReplyCopyWith<_QuickReply> get copyWith => __$QuickReplyCopyWithImpl<_QuickReply>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuickReplyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuickReply&&(identical(other.key, key) || other.key == key)&&(identical(other.textAr, textAr) || other.textAr == textAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,textAr);
}

@override
String toString() {
    return 'QuickReply(key: $key, textAr: $textAr)';
}
}

abstract mixin class _$QuickReplyCopyWith<$Res> implements $QuickReplyCopyWith<$Res> {
  factory _$QuickReplyCopyWith(_QuickReply value, $Res Function(_QuickReply) _then) = __$QuickReplyCopyWithImpl;
@override @useResult
$Res call({
 String key, String textAr
});
}
class __$QuickReplyCopyWithImpl<$Res>
    implements _$QuickReplyCopyWith<$Res> {
  __$QuickReplyCopyWithImpl(this._self, this._then);

  final _QuickReply _self;
  final $Res Function(_QuickReply) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? textAr = null,}) {
  return _then(_QuickReply(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,textAr: null == textAr ? _self.textAr : textAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

mixin _$QuickReplies {
 List<QuickReply> get rider; List<QuickReply> get captain;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuickRepliesCopyWith<QuickReplies> get copyWith => _$QuickRepliesCopyWithImpl<QuickReplies>(this as QuickReplies, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as QuickReplies;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuickReplies&&const DeepCollectionEquality().equals(other.rider, _this.rider)&&const DeepCollectionEquality().equals(other.captain, _this.captain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuickReplies;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.rider),const DeepCollectionEquality().hash(_this.captain));
}

@override
String toString() {
  final _this = this as QuickReplies;
  return 'QuickReplies(rider: ${_this.rider}, captain: ${_this.captain})';
}
}

abstract mixin class $QuickRepliesCopyWith<$Res>  {
  factory $QuickRepliesCopyWith(QuickReplies value, $Res Function(QuickReplies) _then) = _$QuickRepliesCopyWithImpl;
@useResult
$Res call({
 List<QuickReply> rider, List<QuickReply> captain
});
}
class _$QuickRepliesCopyWithImpl<$Res>
    implements $QuickRepliesCopyWith<$Res> {
  _$QuickRepliesCopyWithImpl(this._self, this._then);

  final QuickReplies _self;
  final $Res Function(QuickReplies) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? rider = null,Object? captain = null,}) {
  return _then(QuickReplies(
rider: null == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as List<QuickReply>,captain: null == captain ? _self.captain : captain // ignore: cast_nullable_to_non_nullable
as List<QuickReply>,
  ));
}
}

extension QuickRepliesPatterns on QuickReplies {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuickReplies value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuickReplies() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuickReplies value)  $default,){
final _that = this;
switch (_that) {
case _QuickReplies():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuickReplies value)?  $default,){
final _that = this;
switch (_that) {
case _QuickReplies() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<QuickReply> rider,  List<QuickReply> captain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuickReplies() when $default != null:
return $default(_that.rider,_that.captain);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<QuickReply> rider,  List<QuickReply> captain)  $default,) {final _that = this;
switch (_that) {
case _QuickReplies():
return $default(_that.rider,_that.captain);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<QuickReply> rider,  List<QuickReply> captain)?  $default,) {final _that = this;
switch (_that) {
case _QuickReplies() when $default != null:
return $default(_that.rider,_that.captain);case _:
  return null;
}
}
}

@JsonSerializable()

class _QuickReplies implements QuickReplies {
  const _QuickReplies({ List<QuickReply> rider = const <QuickReply>[],  List<QuickReply> captain = const <QuickReply>[]}): _rider = rider,_captain = captain;
  factory _QuickReplies.fromJson(Map<String, dynamic> json) => _$QuickRepliesFromJson(json);

 final  List<QuickReply> _rider;
@override@JsonKey() List<QuickReply> get rider {
  if (_rider is EqualUnmodifiableListView) return _rider;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rider);
}

 final  List<QuickReply> _captain;
@override@JsonKey() List<QuickReply> get captain {
  if (_captain is EqualUnmodifiableListView) return _captain;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_captain);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuickRepliesCopyWith<_QuickReplies> get copyWith => __$QuickRepliesCopyWithImpl<_QuickReplies>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuickRepliesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuickReplies&&const DeepCollectionEquality().equals(other.rider, _rider)&&const DeepCollectionEquality().equals(other.captain, _captain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_rider),const DeepCollectionEquality().hash(_captain));
}

@override
String toString() {
    return 'QuickReplies(rider: $rider, captain: $captain)';
}
}

abstract mixin class _$QuickRepliesCopyWith<$Res> implements $QuickRepliesCopyWith<$Res> {
  factory _$QuickRepliesCopyWith(_QuickReplies value, $Res Function(_QuickReplies) _then) = __$QuickRepliesCopyWithImpl;
@override @useResult
$Res call({
 List<QuickReply> rider, List<QuickReply> captain
});
}
class __$QuickRepliesCopyWithImpl<$Res>
    implements _$QuickRepliesCopyWith<$Res> {
  __$QuickRepliesCopyWithImpl(this._self, this._then);

  final _QuickReplies _self;
  final $Res Function(_QuickReplies) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? rider = null,Object? captain = null,}) {
  return _then(_QuickReplies(
rider: null == rider ? _self._rider : rider // ignore: cast_nullable_to_non_nullable
as List<QuickReply>,captain: null == captain ? _self._captain : captain // ignore: cast_nullable_to_non_nullable
as List<QuickReply>,
  ));
}
}

mixin _$AppConfig {
 List<Governorate> get governorates; List<VehicleType> get vehicleTypes; MapConfig get map; Map<String, dynamic> get settings; FeatureFlags get features; QuickReplies get quickReplies;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppConfigCopyWith<AppConfig> get copyWith => _$AppConfigCopyWithImpl<AppConfig>(this as AppConfig, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as AppConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppConfig&&const DeepCollectionEquality().equals(other.governorates, _this.governorates)&&const DeepCollectionEquality().equals(other.vehicleTypes, _this.vehicleTypes)&&(identical(other.map, _this.map) || other.map == _this.map)&&const DeepCollectionEquality().equals(other.settings, _this.settings)&&(identical(other.features, _this.features) || other.features == _this.features)&&(identical(other.quickReplies, _this.quickReplies) || other.quickReplies == _this.quickReplies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppConfig;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.governorates),const DeepCollectionEquality().hash(_this.vehicleTypes),_this.map,const DeepCollectionEquality().hash(_this.settings),_this.features,_this.quickReplies);
}

@override
String toString() {
  final _this = this as AppConfig;
  return 'AppConfig(governorates: ${_this.governorates}, vehicleTypes: ${_this.vehicleTypes}, map: ${_this.map}, settings: ${_this.settings}, features: ${_this.features}, quickReplies: ${_this.quickReplies})';
}
}

abstract mixin class $AppConfigCopyWith<$Res>  {
  factory $AppConfigCopyWith(AppConfig value, $Res Function(AppConfig) _then) = _$AppConfigCopyWithImpl;
@useResult
$Res call({
 List<Governorate> governorates, List<VehicleType> vehicleTypes, MapConfig map, Map<String, dynamic> settings, FeatureFlags features, QuickReplies quickReplies
});

$MapConfigCopyWith<$Res> get map;$FeatureFlagsCopyWith<$Res> get features;$QuickRepliesCopyWith<$Res> get quickReplies;
}
class _$AppConfigCopyWithImpl<$Res>
    implements $AppConfigCopyWith<$Res> {
  _$AppConfigCopyWithImpl(this._self, this._then);

  final AppConfig _self;
  final $Res Function(AppConfig) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? governorates = null,Object? vehicleTypes = null,Object? map = null,Object? settings = null,Object? features = null,Object? quickReplies = null,}) {
  return _then(AppConfig(
governorates: null == governorates ? _self.governorates : governorates // ignore: cast_nullable_to_non_nullable
as List<Governorate>,vehicleTypes: null == vehicleTypes ? _self.vehicleTypes : vehicleTypes // ignore: cast_nullable_to_non_nullable
as List<VehicleType>,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as MapConfig,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as FeatureFlags,quickReplies: null == quickReplies ? _self.quickReplies : quickReplies // ignore: cast_nullable_to_non_nullable
as QuickReplies,
  ));
}
@override
@pragma('vm:prefer-inline')
$MapConfigCopyWith<$Res> get map {
  return $MapConfigCopyWith<$Res>(_self.map, (value) {
    return _then(_self.copyWith(map: value));
  });
}
@override
@pragma('vm:prefer-inline')
$FeatureFlagsCopyWith<$Res> get features {
  return $FeatureFlagsCopyWith<$Res>(_self.features, (value) {
    return _then(_self.copyWith(features: value));
  });
}
@override
@pragma('vm:prefer-inline')
$QuickRepliesCopyWith<$Res> get quickReplies {
  return $QuickRepliesCopyWith<$Res>(_self.quickReplies, (value) {
    return _then(_self.copyWith(quickReplies: value));
  });
}
}

extension AppConfigPatterns on AppConfig {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppConfig value)  $default,){
final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Governorate> governorates,  List<VehicleType> vehicleTypes,  MapConfig map,  Map<String, dynamic> settings,  FeatureFlags features,  QuickReplies quickReplies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.governorates,_that.vehicleTypes,_that.map,_that.settings,_that.features,_that.quickReplies);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Governorate> governorates,  List<VehicleType> vehicleTypes,  MapConfig map,  Map<String, dynamic> settings,  FeatureFlags features,  QuickReplies quickReplies)  $default,) {final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that.governorates,_that.vehicleTypes,_that.map,_that.settings,_that.features,_that.quickReplies);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Governorate> governorates,  List<VehicleType> vehicleTypes,  MapConfig map,  Map<String, dynamic> settings,  FeatureFlags features,  QuickReplies quickReplies)?  $default,) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.governorates,_that.vehicleTypes,_that.map,_that.settings,_that.features,_that.quickReplies);case _:
  return null;
}
}
}

@JsonSerializable()

class _AppConfig extends AppConfig {
  const _AppConfig({ List<Governorate> governorates = const <Governorate>[],  List<VehicleType> vehicleTypes = const <VehicleType>[], required this.map,  Map<String, dynamic> settings = const <String, dynamic>{}, this.features = const FeatureFlags(), this.quickReplies = const QuickReplies()}): _governorates = governorates,_vehicleTypes = vehicleTypes,_settings = settings,super._();
  factory _AppConfig.fromJson(Map<String, dynamic> json) => _$AppConfigFromJson(json);

 final  List<Governorate> _governorates;
@override@JsonKey() List<Governorate> get governorates {
  if (_governorates is EqualUnmodifiableListView) return _governorates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_governorates);
}

 final  List<VehicleType> _vehicleTypes;
@override@JsonKey() List<VehicleType> get vehicleTypes {
  if (_vehicleTypes is EqualUnmodifiableListView) return _vehicleTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vehicleTypes);
}

@override final  MapConfig map;
 final  Map<String, dynamic> _settings;
@override@JsonKey() Map<String, dynamic> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}

@override@JsonKey() final  FeatureFlags features;
@override@JsonKey() final  QuickReplies quickReplies;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppConfigCopyWith<_AppConfig> get copyWith => __$AppConfigCopyWithImpl<_AppConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppConfig&&const DeepCollectionEquality().equals(other.governorates, _governorates)&&const DeepCollectionEquality().equals(other.vehicleTypes, _vehicleTypes)&&(identical(other.map, map) || other.map == map)&&const DeepCollectionEquality().equals(other.settings, _settings)&&(identical(other.features, features) || other.features == features)&&(identical(other.quickReplies, quickReplies) || other.quickReplies == quickReplies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_governorates),const DeepCollectionEquality().hash(_vehicleTypes),map,const DeepCollectionEquality().hash(_settings),features,quickReplies);
}

@override
String toString() {
    return 'AppConfig(governorates: $governorates, vehicleTypes: $vehicleTypes, map: $map, settings: $settings, features: $features, quickReplies: $quickReplies)';
}
}

abstract mixin class _$AppConfigCopyWith<$Res> implements $AppConfigCopyWith<$Res> {
  factory _$AppConfigCopyWith(_AppConfig value, $Res Function(_AppConfig) _then) = __$AppConfigCopyWithImpl;
@override @useResult
$Res call({
 List<Governorate> governorates, List<VehicleType> vehicleTypes, MapConfig map, Map<String, dynamic> settings, FeatureFlags features, QuickReplies quickReplies
});

@override $MapConfigCopyWith<$Res> get map;@override $FeatureFlagsCopyWith<$Res> get features;@override $QuickRepliesCopyWith<$Res> get quickReplies;
}
class __$AppConfigCopyWithImpl<$Res>
    implements _$AppConfigCopyWith<$Res> {
  __$AppConfigCopyWithImpl(this._self, this._then);

  final _AppConfig _self;
  final $Res Function(_AppConfig) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? governorates = null,Object? vehicleTypes = null,Object? map = null,Object? settings = null,Object? features = null,Object? quickReplies = null,}) {
  return _then(_AppConfig(
governorates: null == governorates ? _self._governorates : governorates // ignore: cast_nullable_to_non_nullable
as List<Governorate>,vehicleTypes: null == vehicleTypes ? _self._vehicleTypes : vehicleTypes // ignore: cast_nullable_to_non_nullable
as List<VehicleType>,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as MapConfig,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as FeatureFlags,quickReplies: null == quickReplies ? _self.quickReplies : quickReplies // ignore: cast_nullable_to_non_nullable
as QuickReplies,
  ));
}

@override
@pragma('vm:prefer-inline')
$MapConfigCopyWith<$Res> get map {
  return $MapConfigCopyWith<$Res>(_self.map, (value) {
    return _then(_self.copyWith(map: value));
  });
}
@override
@pragma('vm:prefer-inline')
$FeatureFlagsCopyWith<$Res> get features {
  return $FeatureFlagsCopyWith<$Res>(_self.features, (value) {
    return _then(_self.copyWith(features: value));
  });
}
@override
@pragma('vm:prefer-inline')
$QuickRepliesCopyWith<$Res> get quickReplies {
  return $QuickRepliesCopyWith<$Res>(_self.quickReplies, (value) {
    return _then(_self.copyWith(quickReplies: value));
  });
}
}

mixin _$AppVersionInfo {
@BoolFromJson() bool get needsUpdate;@BoolFromJson() bool get isForceUpdate; LatestVersion? get latest;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppVersionInfoCopyWith<AppVersionInfo> get copyWith => _$AppVersionInfoCopyWithImpl<AppVersionInfo>(this as AppVersionInfo, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as AppVersionInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppVersionInfo&&(identical(other.needsUpdate, _this.needsUpdate) || other.needsUpdate == _this.needsUpdate)&&(identical(other.isForceUpdate, _this.isForceUpdate) || other.isForceUpdate == _this.isForceUpdate)&&(identical(other.latest, _this.latest) || other.latest == _this.latest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppVersionInfo;
  return Object.hash(runtimeType,_this.needsUpdate,_this.isForceUpdate,_this.latest);
}

@override
String toString() {
  final _this = this as AppVersionInfo;
  return 'AppVersionInfo(needsUpdate: ${_this.needsUpdate}, isForceUpdate: ${_this.isForceUpdate}, latest: ${_this.latest})';
}
}

abstract mixin class $AppVersionInfoCopyWith<$Res>  {
  factory $AppVersionInfoCopyWith(AppVersionInfo value, $Res Function(AppVersionInfo) _then) = _$AppVersionInfoCopyWithImpl;
@useResult
$Res call({
@BoolFromJson() bool needsUpdate,@BoolFromJson() bool isForceUpdate, LatestVersion? latest
});

$LatestVersionCopyWith<$Res>? get latest;
}
class _$AppVersionInfoCopyWithImpl<$Res>
    implements $AppVersionInfoCopyWith<$Res> {
  _$AppVersionInfoCopyWithImpl(this._self, this._then);

  final AppVersionInfo _self;
  final $Res Function(AppVersionInfo) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? needsUpdate = null,Object? isForceUpdate = null,Object? latest = freezed,}) {
  return _then(AppVersionInfo(
needsUpdate: null == needsUpdate ? _self.needsUpdate : needsUpdate // ignore: cast_nullable_to_non_nullable
as bool,isForceUpdate: null == isForceUpdate ? _self.isForceUpdate : isForceUpdate // ignore: cast_nullable_to_non_nullable
as bool,latest: freezed == latest ? _self.latest : latest // ignore: cast_nullable_to_non_nullable
as LatestVersion?,
  ));
}
@override
@pragma('vm:prefer-inline')
$LatestVersionCopyWith<$Res>? get latest {
    if (_self.latest == null) {
    return null;
  }

  return $LatestVersionCopyWith<$Res>(_self.latest!, (value) {
    return _then(_self.copyWith(latest: value));
  });
}
}

extension AppVersionInfoPatterns on AppVersionInfo {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppVersionInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppVersionInfo() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppVersionInfo value)  $default,){
final _that = this;
switch (_that) {
case _AppVersionInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppVersionInfo value)?  $default,){
final _that = this;
switch (_that) {
case _AppVersionInfo() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@BoolFromJson()  bool needsUpdate, @BoolFromJson()  bool isForceUpdate,  LatestVersion? latest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppVersionInfo() when $default != null:
return $default(_that.needsUpdate,_that.isForceUpdate,_that.latest);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@BoolFromJson()  bool needsUpdate, @BoolFromJson()  bool isForceUpdate,  LatestVersion? latest)  $default,) {final _that = this;
switch (_that) {
case _AppVersionInfo():
return $default(_that.needsUpdate,_that.isForceUpdate,_that.latest);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@BoolFromJson()  bool needsUpdate, @BoolFromJson()  bool isForceUpdate,  LatestVersion? latest)?  $default,) {final _that = this;
switch (_that) {
case _AppVersionInfo() when $default != null:
return $default(_that.needsUpdate,_that.isForceUpdate,_that.latest);case _:
  return null;
}
}
}

@JsonSerializable()

class _AppVersionInfo implements AppVersionInfo {
  const _AppVersionInfo({@BoolFromJson() this.needsUpdate = false, @BoolFromJson() this.isForceUpdate = false, this.latest});
  factory _AppVersionInfo.fromJson(Map<String, dynamic> json) => _$AppVersionInfoFromJson(json);

@override@JsonKey()@BoolFromJson() final  bool needsUpdate;
@override@JsonKey()@BoolFromJson() final  bool isForceUpdate;
@override final  LatestVersion? latest;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppVersionInfoCopyWith<_AppVersionInfo> get copyWith => __$AppVersionInfoCopyWithImpl<_AppVersionInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppVersionInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppVersionInfo&&(identical(other.needsUpdate, needsUpdate) || other.needsUpdate == needsUpdate)&&(identical(other.isForceUpdate, isForceUpdate) || other.isForceUpdate == isForceUpdate)&&(identical(other.latest, latest) || other.latest == latest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,needsUpdate,isForceUpdate,latest);
}

@override
String toString() {
    return 'AppVersionInfo(needsUpdate: $needsUpdate, isForceUpdate: $isForceUpdate, latest: $latest)';
}
}

abstract mixin class _$AppVersionInfoCopyWith<$Res> implements $AppVersionInfoCopyWith<$Res> {
  factory _$AppVersionInfoCopyWith(_AppVersionInfo value, $Res Function(_AppVersionInfo) _then) = __$AppVersionInfoCopyWithImpl;
@override @useResult
$Res call({
@BoolFromJson() bool needsUpdate,@BoolFromJson() bool isForceUpdate, LatestVersion? latest
});

@override $LatestVersionCopyWith<$Res>? get latest;
}
class __$AppVersionInfoCopyWithImpl<$Res>
    implements _$AppVersionInfoCopyWith<$Res> {
  __$AppVersionInfoCopyWithImpl(this._self, this._then);

  final _AppVersionInfo _self;
  final $Res Function(_AppVersionInfo) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? needsUpdate = null,Object? isForceUpdate = null,Object? latest = freezed,}) {
  return _then(_AppVersionInfo(
needsUpdate: null == needsUpdate ? _self.needsUpdate : needsUpdate // ignore: cast_nullable_to_non_nullable
as bool,isForceUpdate: null == isForceUpdate ? _self.isForceUpdate : isForceUpdate // ignore: cast_nullable_to_non_nullable
as bool,latest: freezed == latest ? _self.latest : latest // ignore: cast_nullable_to_non_nullable
as LatestVersion?,
  ));
}

@override
@pragma('vm:prefer-inline')
$LatestVersionCopyWith<$Res>? get latest {
    if (_self.latest == null) {
    return null;
  }

  return $LatestVersionCopyWith<$Res>(_self.latest!, (value) {
    return _then(_self.copyWith(latest: value));
  });
}
}

mixin _$LatestVersion {
 String get versionName; String? get releaseNotesAr; String? get storeUrl; String? get downloadUrl;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LatestVersionCopyWith<LatestVersion> get copyWith => _$LatestVersionCopyWithImpl<LatestVersion>(this as LatestVersion, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as LatestVersion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LatestVersion&&(identical(other.versionName, _this.versionName) || other.versionName == _this.versionName)&&(identical(other.releaseNotesAr, _this.releaseNotesAr) || other.releaseNotesAr == _this.releaseNotesAr)&&(identical(other.storeUrl, _this.storeUrl) || other.storeUrl == _this.storeUrl)&&(identical(other.downloadUrl, _this.downloadUrl) || other.downloadUrl == _this.downloadUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LatestVersion;
  return Object.hash(runtimeType,_this.versionName,_this.releaseNotesAr,_this.storeUrl,_this.downloadUrl);
}

@override
String toString() {
  final _this = this as LatestVersion;
  return 'LatestVersion(versionName: ${_this.versionName}, releaseNotesAr: ${_this.releaseNotesAr}, storeUrl: ${_this.storeUrl}, downloadUrl: ${_this.downloadUrl})';
}
}

abstract mixin class $LatestVersionCopyWith<$Res>  {
  factory $LatestVersionCopyWith(LatestVersion value, $Res Function(LatestVersion) _then) = _$LatestVersionCopyWithImpl;
@useResult
$Res call({
 String versionName, String? releaseNotesAr, String? storeUrl, String? downloadUrl
});
}
class _$LatestVersionCopyWithImpl<$Res>
    implements $LatestVersionCopyWith<$Res> {
  _$LatestVersionCopyWithImpl(this._self, this._then);

  final LatestVersion _self;
  final $Res Function(LatestVersion) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? versionName = null,Object? releaseNotesAr = freezed,Object? storeUrl = freezed,Object? downloadUrl = freezed,}) {
  return _then(LatestVersion(
versionName: null == versionName ? _self.versionName : versionName // ignore: cast_nullable_to_non_nullable
as String,releaseNotesAr: freezed == releaseNotesAr ? _self.releaseNotesAr : releaseNotesAr // ignore: cast_nullable_to_non_nullable
as String?,storeUrl: freezed == storeUrl ? _self.storeUrl : storeUrl // ignore: cast_nullable_to_non_nullable
as String?,downloadUrl: freezed == downloadUrl ? _self.downloadUrl : downloadUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

extension LatestVersionPatterns on LatestVersion {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LatestVersion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LatestVersion() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LatestVersion value)  $default,){
final _that = this;
switch (_that) {
case _LatestVersion():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LatestVersion value)?  $default,){
final _that = this;
switch (_that) {
case _LatestVersion() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String versionName,  String? releaseNotesAr,  String? storeUrl,  String? downloadUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LatestVersion() when $default != null:
return $default(_that.versionName,_that.releaseNotesAr,_that.storeUrl,_that.downloadUrl);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String versionName,  String? releaseNotesAr,  String? storeUrl,  String? downloadUrl)  $default,) {final _that = this;
switch (_that) {
case _LatestVersion():
return $default(_that.versionName,_that.releaseNotesAr,_that.storeUrl,_that.downloadUrl);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String versionName,  String? releaseNotesAr,  String? storeUrl,  String? downloadUrl)?  $default,) {final _that = this;
switch (_that) {
case _LatestVersion() when $default != null:
return $default(_that.versionName,_that.releaseNotesAr,_that.storeUrl,_that.downloadUrl);case _:
  return null;
}
}
}

@JsonSerializable()

class _LatestVersion implements LatestVersion {
  const _LatestVersion({required this.versionName, this.releaseNotesAr, this.storeUrl, this.downloadUrl});
  factory _LatestVersion.fromJson(Map<String, dynamic> json) => _$LatestVersionFromJson(json);

@override final  String versionName;
@override final  String? releaseNotesAr;
@override final  String? storeUrl;
@override final  String? downloadUrl;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LatestVersionCopyWith<_LatestVersion> get copyWith => __$LatestVersionCopyWithImpl<_LatestVersion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LatestVersionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LatestVersion&&(identical(other.versionName, versionName) || other.versionName == versionName)&&(identical(other.releaseNotesAr, releaseNotesAr) || other.releaseNotesAr == releaseNotesAr)&&(identical(other.storeUrl, storeUrl) || other.storeUrl == storeUrl)&&(identical(other.downloadUrl, downloadUrl) || other.downloadUrl == downloadUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,versionName,releaseNotesAr,storeUrl,downloadUrl);
}

@override
String toString() {
    return 'LatestVersion(versionName: $versionName, releaseNotesAr: $releaseNotesAr, storeUrl: $storeUrl, downloadUrl: $downloadUrl)';
}
}

abstract mixin class _$LatestVersionCopyWith<$Res> implements $LatestVersionCopyWith<$Res> {
  factory _$LatestVersionCopyWith(_LatestVersion value, $Res Function(_LatestVersion) _then) = __$LatestVersionCopyWithImpl;
@override @useResult
$Res call({
 String versionName, String? releaseNotesAr, String? storeUrl, String? downloadUrl
});
}
class __$LatestVersionCopyWithImpl<$Res>
    implements _$LatestVersionCopyWith<$Res> {
  __$LatestVersionCopyWithImpl(this._self, this._then);

  final _LatestVersion _self;
  final $Res Function(_LatestVersion) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? versionName = null,Object? releaseNotesAr = freezed,Object? storeUrl = freezed,Object? downloadUrl = freezed,}) {
  return _then(_LatestVersion(
versionName: null == versionName ? _self.versionName : versionName // ignore: cast_nullable_to_non_nullable
as String,releaseNotesAr: freezed == releaseNotesAr ? _self.releaseNotesAr : releaseNotesAr // ignore: cast_nullable_to_non_nullable
as String?,storeUrl: freezed == storeUrl ? _self.storeUrl : storeUrl // ignore: cast_nullable_to_non_nullable
as String?,downloadUrl: freezed == downloadUrl ? _self.downloadUrl : downloadUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

mixin _$HealthStatus {
@BoolFromJson() bool get db; String? get time; String get env;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthStatusCopyWith<HealthStatus> get copyWith => _$HealthStatusCopyWithImpl<HealthStatus>(this as HealthStatus, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as HealthStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthStatus&&(identical(other.db, _this.db) || other.db == _this.db)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.env, _this.env) || other.env == _this.env));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HealthStatus;
  return Object.hash(runtimeType,_this.db,_this.time,_this.env);
}

@override
String toString() {
  final _this = this as HealthStatus;
  return 'HealthStatus(db: ${_this.db}, time: ${_this.time}, env: ${_this.env})';
}
}

abstract mixin class $HealthStatusCopyWith<$Res>  {
  factory $HealthStatusCopyWith(HealthStatus value, $Res Function(HealthStatus) _then) = _$HealthStatusCopyWithImpl;
@useResult
$Res call({
@BoolFromJson() bool db, String? time, String env
});
}
class _$HealthStatusCopyWithImpl<$Res>
    implements $HealthStatusCopyWith<$Res> {
  _$HealthStatusCopyWithImpl(this._self, this._then);

  final HealthStatus _self;
  final $Res Function(HealthStatus) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? db = null,Object? time = freezed,Object? env = null,}) {
  return _then(HealthStatus(
db: null == db ? _self.db : db // ignore: cast_nullable_to_non_nullable
as bool,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as String?,env: null == env ? _self.env : env // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

extension HealthStatusPatterns on HealthStatus {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HealthStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HealthStatus() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HealthStatus value)  $default,){
final _that = this;
switch (_that) {
case _HealthStatus():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HealthStatus value)?  $default,){
final _that = this;
switch (_that) {
case _HealthStatus() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@BoolFromJson()  bool db,  String? time,  String env)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HealthStatus() when $default != null:
return $default(_that.db,_that.time,_that.env);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@BoolFromJson()  bool db,  String? time,  String env)  $default,) {final _that = this;
switch (_that) {
case _HealthStatus():
return $default(_that.db,_that.time,_that.env);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@BoolFromJson()  bool db,  String? time,  String env)?  $default,) {final _that = this;
switch (_that) {
case _HealthStatus() when $default != null:
return $default(_that.db,_that.time,_that.env);case _:
  return null;
}
}
}

@JsonSerializable()

class _HealthStatus implements HealthStatus {
  const _HealthStatus({@BoolFromJson() this.db = false, this.time, this.env = ''});
  factory _HealthStatus.fromJson(Map<String, dynamic> json) => _$HealthStatusFromJson(json);

@override@JsonKey()@BoolFromJson() final  bool db;
@override final  String? time;
@override@JsonKey() final  String env;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthStatusCopyWith<_HealthStatus> get copyWith => __$HealthStatusCopyWithImpl<_HealthStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HealthStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthStatus&&(identical(other.db, db) || other.db == db)&&(identical(other.time, time) || other.time == time)&&(identical(other.env, env) || other.env == env));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,db,time,env);
}

@override
String toString() {
    return 'HealthStatus(db: $db, time: $time, env: $env)';
}
}

abstract mixin class _$HealthStatusCopyWith<$Res> implements $HealthStatusCopyWith<$Res> {
  factory _$HealthStatusCopyWith(_HealthStatus value, $Res Function(_HealthStatus) _then) = __$HealthStatusCopyWithImpl;
@override @useResult
$Res call({
@BoolFromJson() bool db, String? time, String env
});
}
class __$HealthStatusCopyWithImpl<$Res>
    implements _$HealthStatusCopyWith<$Res> {
  __$HealthStatusCopyWithImpl(this._self, this._then);

  final _HealthStatus _self;
  final $Res Function(_HealthStatus) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? db = null,Object? time = freezed,Object? env = null,}) {
  return _then(_HealthStatus(
db: null == db ? _self.db : db // ignore: cast_nullable_to_non_nullable
as bool,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as String?,env: null == env ? _self.env : env // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

// dart format on
