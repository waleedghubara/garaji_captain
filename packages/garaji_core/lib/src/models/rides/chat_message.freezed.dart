// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_message.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$ChatMessage {
@IntFromJson() int get id;@IntFromJson() int get rideId; String get senderType;@NullableIntFromJson() int? get senderId; String? get text; String? get templateKey;@DateTimeIsoConverter() DateTime get createdAt;@NullableDateTimeIsoConverter() DateTime? get readAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMessageCopyWith<ChatMessage> get copyWith => _$ChatMessageCopyWithImpl<ChatMessage>(this as ChatMessage, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as ChatMessage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMessage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.rideId, _this.rideId) || other.rideId == _this.rideId)&&(identical(other.senderType, _this.senderType) || other.senderType == _this.senderType)&&(identical(other.senderId, _this.senderId) || other.senderId == _this.senderId)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.templateKey, _this.templateKey) || other.templateKey == _this.templateKey)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.readAt, _this.readAt) || other.readAt == _this.readAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatMessage;
  return Object.hash(runtimeType,_this.id,_this.rideId,_this.senderType,_this.senderId,_this.text,_this.templateKey,_this.createdAt,_this.readAt);
}

@override
String toString() {
  final _this = this as ChatMessage;
  return 'ChatMessage(id: ${_this.id}, rideId: ${_this.rideId}, senderType: ${_this.senderType}, senderId: ${_this.senderId}, text: ${_this.text}, templateKey: ${_this.templateKey}, createdAt: ${_this.createdAt}, readAt: ${_this.readAt})';
}
}

abstract mixin class $ChatMessageCopyWith<$Res>  {
  factory $ChatMessageCopyWith(ChatMessage value, $Res Function(ChatMessage) _then) = _$ChatMessageCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id,@IntFromJson() int rideId, String senderType,@NullableIntFromJson() int? senderId, String? text, String? templateKey,@DateTimeIsoConverter() DateTime createdAt,@NullableDateTimeIsoConverter() DateTime? readAt
});
}
class _$ChatMessageCopyWithImpl<$Res>
    implements $ChatMessageCopyWith<$Res> {
  _$ChatMessageCopyWithImpl(this._self, this._then);

  final ChatMessage _self;
  final $Res Function(ChatMessage) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rideId = null,Object? senderType = null,Object? senderId = freezed,Object? text = freezed,Object? templateKey = freezed,Object? createdAt = null,Object? readAt = freezed,}) {
  return _then(ChatMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,rideId: null == rideId ? _self.rideId : rideId // ignore: cast_nullable_to_non_nullable
as int,senderType: null == senderType ? _self.senderType : senderType // ignore: cast_nullable_to_non_nullable
as String,senderId: freezed == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,templateKey: freezed == templateKey ? _self.templateKey : templateKey // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
}

extension ChatMessagePatterns on ChatMessage {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMessage value)  $default,){
final _that = this;
switch (_that) {
case _ChatMessage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMessage value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @IntFromJson()  int rideId,  String senderType, @NullableIntFromJson()  int? senderId,  String? text,  String? templateKey, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? readAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that.id,_that.rideId,_that.senderType,_that.senderId,_that.text,_that.templateKey,_that.createdAt,_that.readAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @IntFromJson()  int rideId,  String senderType, @NullableIntFromJson()  int? senderId,  String? text,  String? templateKey, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? readAt)  $default,) {final _that = this;
switch (_that) {
case _ChatMessage():
return $default(_that.id,_that.rideId,_that.senderType,_that.senderId,_that.text,_that.templateKey,_that.createdAt,_that.readAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id, @IntFromJson()  int rideId,  String senderType, @NullableIntFromJson()  int? senderId,  String? text,  String? templateKey, @DateTimeIsoConverter()  DateTime createdAt, @NullableDateTimeIsoConverter()  DateTime? readAt)?  $default,) {final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that.id,_that.rideId,_that.senderType,_that.senderId,_that.text,_that.templateKey,_that.createdAt,_that.readAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _ChatMessage extends ChatMessage {
  const _ChatMessage({@IntFromJson() required this.id, @IntFromJson() required this.rideId, required this.senderType, @NullableIntFromJson() this.senderId, this.text, this.templateKey, @DateTimeIsoConverter() required this.createdAt, @NullableDateTimeIsoConverter() this.readAt}): super._();
  factory _ChatMessage.fromJson(Map<String, dynamic> json) => _$ChatMessageFromJson(json);

@override@IntFromJson() final  int id;
@override@IntFromJson() final  int rideId;
@override final  String senderType;
@override@NullableIntFromJson() final  int? senderId;
@override final  String? text;
@override final  String? templateKey;
@override@DateTimeIsoConverter() final  DateTime createdAt;
@override@NullableDateTimeIsoConverter() final  DateTime? readAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMessageCopyWith<_ChatMessage> get copyWith => __$ChatMessageCopyWithImpl<_ChatMessage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatMessageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.rideId, rideId) || other.rideId == rideId)&&(identical(other.senderType, senderType) || other.senderType == senderType)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.text, text) || other.text == text)&&(identical(other.templateKey, templateKey) || other.templateKey == templateKey)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.readAt, readAt) || other.readAt == readAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,rideId,senderType,senderId,text,templateKey,createdAt,readAt);
}

@override
String toString() {
    return 'ChatMessage(id: $id, rideId: $rideId, senderType: $senderType, senderId: $senderId, text: $text, templateKey: $templateKey, createdAt: $createdAt, readAt: $readAt)';
}
}

abstract mixin class _$ChatMessageCopyWith<$Res> implements $ChatMessageCopyWith<$Res> {
  factory _$ChatMessageCopyWith(_ChatMessage value, $Res Function(_ChatMessage) _then) = __$ChatMessageCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id,@IntFromJson() int rideId, String senderType,@NullableIntFromJson() int? senderId, String? text, String? templateKey,@DateTimeIsoConverter() DateTime createdAt,@NullableDateTimeIsoConverter() DateTime? readAt
});
}
class __$ChatMessageCopyWithImpl<$Res>
    implements _$ChatMessageCopyWith<$Res> {
  __$ChatMessageCopyWithImpl(this._self, this._then);

  final _ChatMessage _self;
  final $Res Function(_ChatMessage) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rideId = null,Object? senderType = null,Object? senderId = freezed,Object? text = freezed,Object? templateKey = freezed,Object? createdAt = null,Object? readAt = freezed,}) {
  return _then(_ChatMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,rideId: null == rideId ? _self.rideId : rideId // ignore: cast_nullable_to_non_nullable
as int,senderType: null == senderType ? _self.senderType : senderType // ignore: cast_nullable_to_non_nullable
as String,senderId: freezed == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,templateKey: freezed == templateKey ? _self.templateKey : templateKey // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
}

// dart format on
