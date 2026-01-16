import 'package:flutter/foundation.dart';

@immutable
class PlantKey {
  static const userId = 'uid';
  static const nickname = 'nickname';
  static const species = 'species';
  static const waterFrequencyDays = 'water_frequency_days';
  static const lastWatered = 'last_watered';
  static const thumbnailUrl = 'thumbnail_url';
  static const imageUrl = 'image_url';
  static const imageName = 'image_name';
  static const aspectRatio = 'aspect_ratio';
  static const thumbnailStorageId = 'thumbnail_storage_id';
  static const originalImageStorageId = 'original_image_storage_id';
  static const careGuides = 'careGuides';
  static const sunlight = 'sunlight';
  static const hardinessZone = 'hardinessZone';

  const PlantKey._();
}