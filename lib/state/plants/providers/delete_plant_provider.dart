import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../typedef/is_loading.dart';
import '../../constants/firebase_collection_name.dart';
import '../../constants/supabase_constants.dart';
import '../models/plant.dart';

part 'delete_plant_provider.g.dart';

@riverpod
class DeletePlant extends _$DeletePlant {
  @override
  IsLoading build() => false;

  Future<bool> deletePlant({required Plant plant}) async {
    state = true;

    try {
      await _deletePlantFiles(plant: plant);

      await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.plants)
          .doc(plant.id)
          .delete();

      return true;

    } catch (e) {
      print("Error deleting plant: $e");
      return false;
    } finally {
      state = false;
    }
  }

  Future<void> _deletePlantFiles({required Plant plant}) async {
    final fileName = plant.imageName;
    final userId = plant.userId;

    final paths = [
      '$userId/${SupabaseConstants.images}/$fileName.jpg',
      '$userId/${SupabaseConstants.thumbnails}/$fileName.jpg',
    ];

    await Supabase.instance.client.storage
        .from(SupabaseConstants.users)
        .remove(paths);
  }
}
