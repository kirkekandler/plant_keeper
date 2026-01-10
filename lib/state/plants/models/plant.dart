import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant_keeper/state/converters/server_timestamp_converter.dart';

part 'plant.freezed.dart';
part 'plant.g.dart';

@freezed
abstract class Plant with _$Plant {
  const factory Plant({
    String id,
    required String userId,
    required String nickname,
    required String species,
    required int waterFrequencyDays,
    @ServerTimestampConverter() required DateTime lastWatered,
    String? imageUrl,
  }) = _Plant;

  factory Plant.fromJson(Map<String, dynamic> json) => _$PlantFromJson(json);
}