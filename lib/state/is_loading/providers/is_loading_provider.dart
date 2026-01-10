import 'package:plant_keeper/state/plants/providers/add_plant_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../auth/providers/authentication_provider.dart';

part 'is_loading_provider.g.dart';

@riverpod
bool isLoading(Ref ref) {
  final authProvider = ref.watch(authenticationProvider);
  final isSavingPlant = ref.watch(addPlantProvider);
  return authProvider.isLoading || isSavingPlant;
}
