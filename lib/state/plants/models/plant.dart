import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant_keeper/state/converters/server_timestamp_converter.dart';
import 'package:plant_keeper/state/plants/models/plant_key.dart';
import 'package:plant_keeper/typedef/user_id.dart';

part 'plant.freezed.dart';
part 'plant.g.dart';

@freezed
abstract class Plant with _$Plant {
  const factory Plant({
    @JsonKey(includeToJson: false) String? id,
    @JsonKey(name: PlantKey.userId) required UserId userId,
    @JsonKey(name: PlantKey.nickname) required String nickname,
    @JsonKey(name: PlantKey.species) String? species,
    @JsonKey(name: PlantKey.waterFrequencyDays) required int waterFrequencyDays,
    @JsonKey(name: PlantKey.lastWatered)
    @ServerTimestampConverter() required DateTime lastWatered,
    @JsonKey(name: PlantKey.imageUrl) String? imageUrl,
    @JsonKey(name: PlantKey.thumbnailUrl) String? thumbnailUrl,
    @JsonKey(name: PlantKey.imageName) String? imageName,
    @JsonKey(name: PlantKey.aspectRatio)
    @Default(1.0) double aspectRatio,
    @JsonKey(name: PlantKey.thumbnailStorageId) String? thumbnailStorageId,
    @JsonKey(name: PlantKey.originalImageStorageId) String? originalImageStorageId,
  }) = _Plant;

  factory Plant.fromJson(Map<String, dynamic> json) => _$PlantFromJson(json);
}