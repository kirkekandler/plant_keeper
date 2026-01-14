import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../auth/providers/user_id_provider.dart';
import '../../constants/firebase_collection_name.dart';
import '../models/plant.dart';
import '../models/plant_key.dart';

part 'user_plants_provider.g.dart';

@riverpod
Stream<Iterable<Plant>> userPlants(Ref ref) {
  final userId = ref.watch(userIdProvider);

  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.plants)
      .where(PlantKey.userId, isEqualTo: userId)
      .snapshots()
      .map((snapshot) {

    final plants = snapshot.docs.map(
          (doc) => Plant.fromJson(doc.data()).copyWith(id: doc.id),
    ).toList();

    plants.sort((a, b) {
      final aNextWatering = a.lastWatered.add(Duration(days: a.waterFrequencyDays));
      final bNextWatering = b.lastWatered.add(Duration(days: b.waterFrequencyDays));

      return aNextWatering.compareTo(bNextWatering);
    });

    return plants;
  });
}