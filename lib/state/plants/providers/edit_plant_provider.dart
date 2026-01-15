import 'dart:io';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image/image.dart' as img;
import 'package:plant_keeper/state/constants/firebase_collection_name.dart';
import 'package:plant_keeper/state/plants/models/plant_key.dart';
import 'package:plant_keeper/state/constants/image_constants.dart';
import 'package:plant_keeper/state/constants/supabase_constants.dart';
import 'package:plant_keeper/typedef/is_loading.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

part 'edit_plant_provider.g.dart';

@riverpod
class EditPlant extends _$EditPlant {

  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> updatePlant({
    required String plantId,
    required String userId,
    required String nickname,
    required String species,
    required int frequency,
    required DateTime lastWatered,
    File? newImageFile,
    String? oldImageStorageId,
    String? oldThumbnailStorageId,
  }) async {
    isLoading = true;

    try {
      final Map<String, dynamic> updates = {
        PlantKey.nickname: nickname,
        PlantKey.species: species,
        PlantKey.waterFrequencyDays: frequency,
        PlantKey.lastWatered: Timestamp.fromDate(lastWatered),
      };

      if (newImageFile != null) {

        final fileAsImage = img.decodeImage(newImageFile.readAsBytesSync());
        if (fileAsImage == null) {
          isLoading = false;
          return false;
        }

        final thumbnail = img.copyResize(fileAsImage, width: ImageConstants.imageThumbnailWidth);
        final thumbnailData = img.encodeJpg(thumbnail);

        final fileName = const Uuid().v4();


        final String thumbnailRef = await Supabase.instance.client.storage
            .from(SupabaseConstants.users)
            .uploadBinary("/$userId/${SupabaseConstants.thumbnails}/$fileName.jpg", Uint8List.fromList(thumbnailData));

        final String imageRef = await Supabase.instance.client.storage
            .from(SupabaseConstants.users)
            .upload("/$userId/${SupabaseConstants.images}/$fileName.jpg", newImageFile);

        updates[PlantKey.imageUrl] = SupabaseConstants.downloadUrl + imageRef;
        updates[PlantKey.thumbnailUrl] = SupabaseConstants.downloadUrl + thumbnailRef;
        updates[PlantKey.imageName] = fileName;
        updates[PlantKey.originalImageStorageId] = imageRef;
        updates[PlantKey.thumbnailStorageId] = thumbnailRef;

        if (oldImageStorageId != null) {
          await Supabase.instance.client.storage.from(SupabaseConstants.users).remove([oldImageStorageId]);
        }
        if (oldThumbnailStorageId != null) {
          await Supabase.instance.client.storage.from(SupabaseConstants.users).remove([oldThumbnailStorageId]);
        }
      }

      await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.plants)
          .doc(plantId)
          .update(updates);

      isLoading = false;
      return true;

    } catch (e) {
      print("Error while updating the plant: $e");
      isLoading = false;
      return false;
    }
  }
}