// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Plant {

@JsonKey(includeToJson: false) String? get id;@JsonKey(name: PlantKey.userId) UserId get userId;@JsonKey(name: PlantKey.nickname) String get nickname;@JsonKey(name: PlantKey.species) String? get species;@JsonKey(name: PlantKey.waterFrequencyDays) int get waterFrequencyDays;@JsonKey(name: PlantKey.lastWatered)@ServerTimestampConverter() DateTime get lastWatered;@JsonKey(name: PlantKey.imageUrl) String? get imageUrl;@JsonKey(name: PlantKey.thumbnailUrl) String? get thumbnailUrl;@JsonKey(name: PlantKey.imageName) String? get imageName;@JsonKey(name: PlantKey.aspectRatio) double get aspectRatio;@JsonKey(name: PlantKey.thumbnailStorageId) String? get thumbnailStorageId;@JsonKey(name: PlantKey.originalImageStorageId) String? get originalImageStorageId;@JsonKey(name: PlantKey.careGuides) Map<String, String>? get careGuides;@JsonKey(name: PlantKey.sunlight) List<String>? get sunlight;@JsonKey(name: PlantKey.hardinessZone) String? get hardinessZone;
/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlantCopyWith<Plant> get copyWith => _$PlantCopyWithImpl<Plant>(this as Plant, _$identity);

  /// Serializes this Plant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plant&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.species, species) || other.species == species)&&(identical(other.waterFrequencyDays, waterFrequencyDays) || other.waterFrequencyDays == waterFrequencyDays)&&(identical(other.lastWatered, lastWatered) || other.lastWatered == lastWatered)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.imageName, imageName) || other.imageName == imageName)&&(identical(other.aspectRatio, aspectRatio) || other.aspectRatio == aspectRatio)&&(identical(other.thumbnailStorageId, thumbnailStorageId) || other.thumbnailStorageId == thumbnailStorageId)&&(identical(other.originalImageStorageId, originalImageStorageId) || other.originalImageStorageId == originalImageStorageId)&&const DeepCollectionEquality().equals(other.careGuides, careGuides)&&const DeepCollectionEquality().equals(other.sunlight, sunlight)&&(identical(other.hardinessZone, hardinessZone) || other.hardinessZone == hardinessZone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,nickname,species,waterFrequencyDays,lastWatered,imageUrl,thumbnailUrl,imageName,aspectRatio,thumbnailStorageId,originalImageStorageId,const DeepCollectionEquality().hash(careGuides),const DeepCollectionEquality().hash(sunlight),hardinessZone);

@override
String toString() {
  return 'Plant(id: $id, userId: $userId, nickname: $nickname, species: $species, waterFrequencyDays: $waterFrequencyDays, lastWatered: $lastWatered, imageUrl: $imageUrl, thumbnailUrl: $thumbnailUrl, imageName: $imageName, aspectRatio: $aspectRatio, thumbnailStorageId: $thumbnailStorageId, originalImageStorageId: $originalImageStorageId, careGuides: $careGuides, sunlight: $sunlight, hardinessZone: $hardinessZone)';
}


}

/// @nodoc
abstract mixin class $PlantCopyWith<$Res>  {
  factory $PlantCopyWith(Plant value, $Res Function(Plant) _then) = _$PlantCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String? id,@JsonKey(name: PlantKey.userId) UserId userId,@JsonKey(name: PlantKey.nickname) String nickname,@JsonKey(name: PlantKey.species) String? species,@JsonKey(name: PlantKey.waterFrequencyDays) int waterFrequencyDays,@JsonKey(name: PlantKey.lastWatered)@ServerTimestampConverter() DateTime lastWatered,@JsonKey(name: PlantKey.imageUrl) String? imageUrl,@JsonKey(name: PlantKey.thumbnailUrl) String? thumbnailUrl,@JsonKey(name: PlantKey.imageName) String? imageName,@JsonKey(name: PlantKey.aspectRatio) double aspectRatio,@JsonKey(name: PlantKey.thumbnailStorageId) String? thumbnailStorageId,@JsonKey(name: PlantKey.originalImageStorageId) String? originalImageStorageId,@JsonKey(name: PlantKey.careGuides) Map<String, String>? careGuides,@JsonKey(name: PlantKey.sunlight) List<String>? sunlight,@JsonKey(name: PlantKey.hardinessZone) String? hardinessZone
});




}
/// @nodoc
class _$PlantCopyWithImpl<$Res>
    implements $PlantCopyWith<$Res> {
  _$PlantCopyWithImpl(this._self, this._then);

  final Plant _self;
  final $Res Function(Plant) _then;

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? userId = null,Object? nickname = null,Object? species = freezed,Object? waterFrequencyDays = null,Object? lastWatered = null,Object? imageUrl = freezed,Object? thumbnailUrl = freezed,Object? imageName = freezed,Object? aspectRatio = null,Object? thumbnailStorageId = freezed,Object? originalImageStorageId = freezed,Object? careGuides = freezed,Object? sunlight = freezed,Object? hardinessZone = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as UserId,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as String?,waterFrequencyDays: null == waterFrequencyDays ? _self.waterFrequencyDays : waterFrequencyDays // ignore: cast_nullable_to_non_nullable
as int,lastWatered: null == lastWatered ? _self.lastWatered : lastWatered // ignore: cast_nullable_to_non_nullable
as DateTime,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,imageName: freezed == imageName ? _self.imageName : imageName // ignore: cast_nullable_to_non_nullable
as String?,aspectRatio: null == aspectRatio ? _self.aspectRatio : aspectRatio // ignore: cast_nullable_to_non_nullable
as double,thumbnailStorageId: freezed == thumbnailStorageId ? _self.thumbnailStorageId : thumbnailStorageId // ignore: cast_nullable_to_non_nullable
as String?,originalImageStorageId: freezed == originalImageStorageId ? _self.originalImageStorageId : originalImageStorageId // ignore: cast_nullable_to_non_nullable
as String?,careGuides: freezed == careGuides ? _self.careGuides : careGuides // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,sunlight: freezed == sunlight ? _self.sunlight : sunlight // ignore: cast_nullable_to_non_nullable
as List<String>?,hardinessZone: freezed == hardinessZone ? _self.hardinessZone : hardinessZone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Plant].
extension PlantPatterns on Plant {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Plant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Plant() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Plant value)  $default,){
final _that = this;
switch (_that) {
case _Plant():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Plant value)?  $default,){
final _that = this;
switch (_that) {
case _Plant() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String? id, @JsonKey(name: PlantKey.userId)  UserId userId, @JsonKey(name: PlantKey.nickname)  String nickname, @JsonKey(name: PlantKey.species)  String? species, @JsonKey(name: PlantKey.waterFrequencyDays)  int waterFrequencyDays, @JsonKey(name: PlantKey.lastWatered)@ServerTimestampConverter()  DateTime lastWatered, @JsonKey(name: PlantKey.imageUrl)  String? imageUrl, @JsonKey(name: PlantKey.thumbnailUrl)  String? thumbnailUrl, @JsonKey(name: PlantKey.imageName)  String? imageName, @JsonKey(name: PlantKey.aspectRatio)  double aspectRatio, @JsonKey(name: PlantKey.thumbnailStorageId)  String? thumbnailStorageId, @JsonKey(name: PlantKey.originalImageStorageId)  String? originalImageStorageId, @JsonKey(name: PlantKey.careGuides)  Map<String, String>? careGuides, @JsonKey(name: PlantKey.sunlight)  List<String>? sunlight, @JsonKey(name: PlantKey.hardinessZone)  String? hardinessZone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Plant() when $default != null:
return $default(_that.id,_that.userId,_that.nickname,_that.species,_that.waterFrequencyDays,_that.lastWatered,_that.imageUrl,_that.thumbnailUrl,_that.imageName,_that.aspectRatio,_that.thumbnailStorageId,_that.originalImageStorageId,_that.careGuides,_that.sunlight,_that.hardinessZone);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String? id, @JsonKey(name: PlantKey.userId)  UserId userId, @JsonKey(name: PlantKey.nickname)  String nickname, @JsonKey(name: PlantKey.species)  String? species, @JsonKey(name: PlantKey.waterFrequencyDays)  int waterFrequencyDays, @JsonKey(name: PlantKey.lastWatered)@ServerTimestampConverter()  DateTime lastWatered, @JsonKey(name: PlantKey.imageUrl)  String? imageUrl, @JsonKey(name: PlantKey.thumbnailUrl)  String? thumbnailUrl, @JsonKey(name: PlantKey.imageName)  String? imageName, @JsonKey(name: PlantKey.aspectRatio)  double aspectRatio, @JsonKey(name: PlantKey.thumbnailStorageId)  String? thumbnailStorageId, @JsonKey(name: PlantKey.originalImageStorageId)  String? originalImageStorageId, @JsonKey(name: PlantKey.careGuides)  Map<String, String>? careGuides, @JsonKey(name: PlantKey.sunlight)  List<String>? sunlight, @JsonKey(name: PlantKey.hardinessZone)  String? hardinessZone)  $default,) {final _that = this;
switch (_that) {
case _Plant():
return $default(_that.id,_that.userId,_that.nickname,_that.species,_that.waterFrequencyDays,_that.lastWatered,_that.imageUrl,_that.thumbnailUrl,_that.imageName,_that.aspectRatio,_that.thumbnailStorageId,_that.originalImageStorageId,_that.careGuides,_that.sunlight,_that.hardinessZone);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String? id, @JsonKey(name: PlantKey.userId)  UserId userId, @JsonKey(name: PlantKey.nickname)  String nickname, @JsonKey(name: PlantKey.species)  String? species, @JsonKey(name: PlantKey.waterFrequencyDays)  int waterFrequencyDays, @JsonKey(name: PlantKey.lastWatered)@ServerTimestampConverter()  DateTime lastWatered, @JsonKey(name: PlantKey.imageUrl)  String? imageUrl, @JsonKey(name: PlantKey.thumbnailUrl)  String? thumbnailUrl, @JsonKey(name: PlantKey.imageName)  String? imageName, @JsonKey(name: PlantKey.aspectRatio)  double aspectRatio, @JsonKey(name: PlantKey.thumbnailStorageId)  String? thumbnailStorageId, @JsonKey(name: PlantKey.originalImageStorageId)  String? originalImageStorageId, @JsonKey(name: PlantKey.careGuides)  Map<String, String>? careGuides, @JsonKey(name: PlantKey.sunlight)  List<String>? sunlight, @JsonKey(name: PlantKey.hardinessZone)  String? hardinessZone)?  $default,) {final _that = this;
switch (_that) {
case _Plant() when $default != null:
return $default(_that.id,_that.userId,_that.nickname,_that.species,_that.waterFrequencyDays,_that.lastWatered,_that.imageUrl,_that.thumbnailUrl,_that.imageName,_that.aspectRatio,_that.thumbnailStorageId,_that.originalImageStorageId,_that.careGuides,_that.sunlight,_that.hardinessZone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Plant implements Plant {
  const _Plant({@JsonKey(includeToJson: false) this.id, @JsonKey(name: PlantKey.userId) required this.userId, @JsonKey(name: PlantKey.nickname) required this.nickname, @JsonKey(name: PlantKey.species) this.species, @JsonKey(name: PlantKey.waterFrequencyDays) required this.waterFrequencyDays, @JsonKey(name: PlantKey.lastWatered)@ServerTimestampConverter() required this.lastWatered, @JsonKey(name: PlantKey.imageUrl) this.imageUrl, @JsonKey(name: PlantKey.thumbnailUrl) this.thumbnailUrl, @JsonKey(name: PlantKey.imageName) this.imageName, @JsonKey(name: PlantKey.aspectRatio) this.aspectRatio = 1.0, @JsonKey(name: PlantKey.thumbnailStorageId) this.thumbnailStorageId, @JsonKey(name: PlantKey.originalImageStorageId) this.originalImageStorageId, @JsonKey(name: PlantKey.careGuides) final  Map<String, String>? careGuides, @JsonKey(name: PlantKey.sunlight) final  List<String>? sunlight, @JsonKey(name: PlantKey.hardinessZone) this.hardinessZone}): _careGuides = careGuides,_sunlight = sunlight;
  factory _Plant.fromJson(Map<String, dynamic> json) => _$PlantFromJson(json);

@override@JsonKey(includeToJson: false) final  String? id;
@override@JsonKey(name: PlantKey.userId) final  UserId userId;
@override@JsonKey(name: PlantKey.nickname) final  String nickname;
@override@JsonKey(name: PlantKey.species) final  String? species;
@override@JsonKey(name: PlantKey.waterFrequencyDays) final  int waterFrequencyDays;
@override@JsonKey(name: PlantKey.lastWatered)@ServerTimestampConverter() final  DateTime lastWatered;
@override@JsonKey(name: PlantKey.imageUrl) final  String? imageUrl;
@override@JsonKey(name: PlantKey.thumbnailUrl) final  String? thumbnailUrl;
@override@JsonKey(name: PlantKey.imageName) final  String? imageName;
@override@JsonKey(name: PlantKey.aspectRatio) final  double aspectRatio;
@override@JsonKey(name: PlantKey.thumbnailStorageId) final  String? thumbnailStorageId;
@override@JsonKey(name: PlantKey.originalImageStorageId) final  String? originalImageStorageId;
 final  Map<String, String>? _careGuides;
@override@JsonKey(name: PlantKey.careGuides) Map<String, String>? get careGuides {
  final value = _careGuides;
  if (value == null) return null;
  if (_careGuides is EqualUnmodifiableMapView) return _careGuides;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<String>? _sunlight;
@override@JsonKey(name: PlantKey.sunlight) List<String>? get sunlight {
  final value = _sunlight;
  if (value == null) return null;
  if (_sunlight is EqualUnmodifiableListView) return _sunlight;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: PlantKey.hardinessZone) final  String? hardinessZone;

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlantCopyWith<_Plant> get copyWith => __$PlantCopyWithImpl<_Plant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Plant&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.species, species) || other.species == species)&&(identical(other.waterFrequencyDays, waterFrequencyDays) || other.waterFrequencyDays == waterFrequencyDays)&&(identical(other.lastWatered, lastWatered) || other.lastWatered == lastWatered)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.imageName, imageName) || other.imageName == imageName)&&(identical(other.aspectRatio, aspectRatio) || other.aspectRatio == aspectRatio)&&(identical(other.thumbnailStorageId, thumbnailStorageId) || other.thumbnailStorageId == thumbnailStorageId)&&(identical(other.originalImageStorageId, originalImageStorageId) || other.originalImageStorageId == originalImageStorageId)&&const DeepCollectionEquality().equals(other._careGuides, _careGuides)&&const DeepCollectionEquality().equals(other._sunlight, _sunlight)&&(identical(other.hardinessZone, hardinessZone) || other.hardinessZone == hardinessZone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,nickname,species,waterFrequencyDays,lastWatered,imageUrl,thumbnailUrl,imageName,aspectRatio,thumbnailStorageId,originalImageStorageId,const DeepCollectionEquality().hash(_careGuides),const DeepCollectionEquality().hash(_sunlight),hardinessZone);

@override
String toString() {
  return 'Plant(id: $id, userId: $userId, nickname: $nickname, species: $species, waterFrequencyDays: $waterFrequencyDays, lastWatered: $lastWatered, imageUrl: $imageUrl, thumbnailUrl: $thumbnailUrl, imageName: $imageName, aspectRatio: $aspectRatio, thumbnailStorageId: $thumbnailStorageId, originalImageStorageId: $originalImageStorageId, careGuides: $careGuides, sunlight: $sunlight, hardinessZone: $hardinessZone)';
}


}

/// @nodoc
abstract mixin class _$PlantCopyWith<$Res> implements $PlantCopyWith<$Res> {
  factory _$PlantCopyWith(_Plant value, $Res Function(_Plant) _then) = __$PlantCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String? id,@JsonKey(name: PlantKey.userId) UserId userId,@JsonKey(name: PlantKey.nickname) String nickname,@JsonKey(name: PlantKey.species) String? species,@JsonKey(name: PlantKey.waterFrequencyDays) int waterFrequencyDays,@JsonKey(name: PlantKey.lastWatered)@ServerTimestampConverter() DateTime lastWatered,@JsonKey(name: PlantKey.imageUrl) String? imageUrl,@JsonKey(name: PlantKey.thumbnailUrl) String? thumbnailUrl,@JsonKey(name: PlantKey.imageName) String? imageName,@JsonKey(name: PlantKey.aspectRatio) double aspectRatio,@JsonKey(name: PlantKey.thumbnailStorageId) String? thumbnailStorageId,@JsonKey(name: PlantKey.originalImageStorageId) String? originalImageStorageId,@JsonKey(name: PlantKey.careGuides) Map<String, String>? careGuides,@JsonKey(name: PlantKey.sunlight) List<String>? sunlight,@JsonKey(name: PlantKey.hardinessZone) String? hardinessZone
});




}
/// @nodoc
class __$PlantCopyWithImpl<$Res>
    implements _$PlantCopyWith<$Res> {
  __$PlantCopyWithImpl(this._self, this._then);

  final _Plant _self;
  final $Res Function(_Plant) _then;

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? userId = null,Object? nickname = null,Object? species = freezed,Object? waterFrequencyDays = null,Object? lastWatered = null,Object? imageUrl = freezed,Object? thumbnailUrl = freezed,Object? imageName = freezed,Object? aspectRatio = null,Object? thumbnailStorageId = freezed,Object? originalImageStorageId = freezed,Object? careGuides = freezed,Object? sunlight = freezed,Object? hardinessZone = freezed,}) {
  return _then(_Plant(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as UserId,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,species: freezed == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as String?,waterFrequencyDays: null == waterFrequencyDays ? _self.waterFrequencyDays : waterFrequencyDays // ignore: cast_nullable_to_non_nullable
as int,lastWatered: null == lastWatered ? _self.lastWatered : lastWatered // ignore: cast_nullable_to_non_nullable
as DateTime,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,imageName: freezed == imageName ? _self.imageName : imageName // ignore: cast_nullable_to_non_nullable
as String?,aspectRatio: null == aspectRatio ? _self.aspectRatio : aspectRatio // ignore: cast_nullable_to_non_nullable
as double,thumbnailStorageId: freezed == thumbnailStorageId ? _self.thumbnailStorageId : thumbnailStorageId // ignore: cast_nullable_to_non_nullable
as String?,originalImageStorageId: freezed == originalImageStorageId ? _self.originalImageStorageId : originalImageStorageId // ignore: cast_nullable_to_non_nullable
as String?,careGuides: freezed == careGuides ? _self._careGuides : careGuides // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,sunlight: freezed == sunlight ? _self._sunlight : sunlight // ignore: cast_nullable_to_non_nullable
as List<String>?,hardinessZone: freezed == hardinessZone ? _self.hardinessZone : hardinessZone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
