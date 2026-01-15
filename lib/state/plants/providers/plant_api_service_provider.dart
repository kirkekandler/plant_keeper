import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plant_keeper/state/plants/services/plant_api_service.dart';

part 'plant_api_service_provider.g.dart';

@riverpod
PlantApiService plantApiService(Ref ref) {
  return PlantApiService();
}