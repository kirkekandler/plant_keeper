import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../typedef/is_loading.dart';

part 'plant_upload_provider.g.dart';

@riverpod
class PlantUpload extends _$PlantUpload {

  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> savePlant({
    required String userId,
    required String nickname,
    required String species,
    required int frequency,
    File? imageFile,
  }) async {

    isLoading = true;

    try {
      String? imageUrl;

      /*
      if (imageFile != null) {

        final fileName = const Uuid().v4();

        final storageRef = FirebaseStorage.instance
            .ref()
            .child('users/$userId/plants/$fileName.jpg');

        await storageRef.putFile(imageFile);

        imageUrl = await storageRef.getDownloadURL();
      }

       */

      // 3. Paneme andmed kokku (Payload)
      // NB! Kasutame Map'i, või kui sul on Plant mudelil .toJson(), kasuta seda.
      final plantData = {
        'userId': userId,
        'nickname': nickname,
        'species': species,
        'waterFrequencyDays': frequency,
        'lastWatered': FieldValue.serverTimestamp(),
        'imageUrl': imageUrl,
        'createdAt': FieldValue.serverTimestamp(),
      };

      // 4. Salvestame Firestore'i
      // Struktuur: users -> {userId} -> plants -> {uus_taim}
      await FirebaseFirestore.instance
          .collection('plants')
          .add(plantData);

      isLoading = false;
      return true;

    } catch (e) {
      print("Error while saving a plant: $e");
      return false;
    } finally {
      isLoading = false;
    }
  }
}