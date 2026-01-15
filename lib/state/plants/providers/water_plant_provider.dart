import 'package:plant_keeper/state/constants/firebase_collection_name.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:plant_keeper/state/plants/models/plant_key.dart';

import '../../../typedef/is_loading.dart';

part 'water_plant_provider.g.dart';

@riverpod
class WaterPlant extends _$WaterPlant {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> waterPlant(String plantId) async {
    isLoading = true;

    try {
      await FirebaseFirestore.instance.collection(FirebaseCollectionName.plants).doc(plantId).update(
        {PlantKey.lastWatered: FieldValue.serverTimestamp()},
      );
      isLoading = false;
      return true;
    } catch (_) {
      return false;
    } finally {
      isLoading = false;
    }
  }
}
