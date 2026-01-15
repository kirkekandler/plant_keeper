import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';
import 'package:plant_keeper/state/plants/providers/user_plants_provider.dart';

part 'single_plant_provider.g.dart';

@riverpod
Plant? singlePlant(Ref ref, String plantId) {
  final plants = ref.watch(userPlantsProvider);

  final plantsList = plants.value;

  if (plantsList == null) {
    return null;
  }

  try {
    return plantsList.firstWhere((p) => p.id == plantId);
  } catch (_) {
    return null;
  }
}
