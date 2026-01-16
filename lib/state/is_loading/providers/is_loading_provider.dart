import 'package:plant_keeper/state/plants/providers/add_plant_provider.dart';
import 'package:plant_keeper/state/plants/providers/delete_plant_provider.dart';
import 'package:plant_keeper/state/plants/providers/edit_plant_provider.dart';
import 'package:plant_keeper/state/plants/providers/water_plant_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../auth/providers/authentication_provider.dart';

part 'is_loading_provider.g.dart';

@riverpod
bool isLoading(Ref ref) {
  final authProvider = ref.watch(authenticationProvider);
  final isSavingPlant = ref.watch(addPlantProvider);
  final isWateringPlant = ref.watch(waterPlantProvider);
  final isUpdatingPlant = ref.watch(editPlantProvider);
  final isDeletingPlant = ref.watch(deletePlantProvider);
  return authProvider.isLoading ||
      isSavingPlant ||
      isWateringPlant ||
      isUpdatingPlant ||
      isDeletingPlant;
}
