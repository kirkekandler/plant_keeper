// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Plant _$PlantFromJson(Map<String, dynamic> json) => _Plant(
  id: json['id'] as String?,
  userId: json['uid'] as String,
  nickname: json['nickname'] as String,
  species: json['species'] as String?,
  waterFrequencyDays: (json['water_frequency_days'] as num).toInt(),
  lastWatered: const ServerTimestampConverter().fromJson(
    json['last_watered'] as Object,
  ),
  imageUrl: json['image_url'] as String?,
  thumbnailUrl: json['thumbnail_url'] as String?,
  imageName: json['image_name'] as String?,
  aspectRatio: (json['aspect_ratio'] as num?)?.toDouble() ?? 1.0,
  thumbnailStorageId: json['thumbnail_storage_id'] as String?,
  originalImageStorageId: json['original_image_storage_id'] as String?,
  careGuides: (json['careGuides'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  sunlight: (json['sunlight'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  hardinessZone: json['hardinessZone'] as String?,
);

Map<String, dynamic> _$PlantToJson(_Plant instance) => <String, dynamic>{
  'uid': instance.userId,
  'nickname': instance.nickname,
  'species': instance.species,
  'water_frequency_days': instance.waterFrequencyDays,
  'last_watered': const ServerTimestampConverter().toJson(instance.lastWatered),
  'image_url': instance.imageUrl,
  'thumbnail_url': instance.thumbnailUrl,
  'image_name': instance.imageName,
  'aspect_ratio': instance.aspectRatio,
  'thumbnail_storage_id': instance.thumbnailStorageId,
  'original_image_storage_id': instance.originalImageStorageId,
  'careGuides': instance.careGuides,
  'sunlight': instance.sunlight,
  'hardinessZone': instance.hardinessZone,
};
