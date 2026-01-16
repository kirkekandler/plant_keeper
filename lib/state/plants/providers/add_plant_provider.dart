import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:plant_keeper/state/constants/firebase_collection_name.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../typedef/is_loading.dart';
import 'package:uuid/uuid.dart';
import '../../constants/image_constants.dart';
import '../../constants/supabase_constants.dart';
import '../models/plant.dart';

part 'add_plant_provider.g.dart';

@riverpod
class AddPlant extends _$AddPlant {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> savePlant({
    required String userId,
    required String nickname,
    required String species,
    required int frequency,
    required DateTime lastWatered,
    File? imageFile,

    String? apiImageUrl,
    String? apiThumbnailUrl,

    Map<String, String>? careGuides,
    List<String>? sunlight,
    String? hardinessZone,

  }) async {
    isLoading = true;

    String? finalImageUrl;
    String? finalThumbnailUrl;
    String? fileName;
    String? thumbnailRef;
    String? imageRef;

    try {
      if (imageFile != null) {
        final fileAsImage = img.decodeImage(imageFile.readAsBytesSync());
        if (fileAsImage == null) {
          isLoading = false;
          return false;
        }

        final thumbnail = img.copyResize(
          fileAsImage,
          width: ImageConstants.imageThumbnailWidth,
        );

        final thumbnailData = img.encodeJpg(thumbnail);
        final thumbnailUint8List = Uint8List.fromList(thumbnailData);

        fileName = const Uuid().v4();

        thumbnailRef = await Supabase.instance.client.storage
            .from(SupabaseConstants.users)
            .uploadBinary(
              "/$userId/${SupabaseConstants.thumbnails}/$fileName.jpg",
              thumbnailUint8List,
            );

        finalThumbnailUrl = SupabaseConstants.downloadUrl + thumbnailRef;

        imageRef = await Supabase.instance.client.storage
            .from(SupabaseConstants.users)
            .upload(
              "/$userId/${SupabaseConstants.images}/$fileName.jpg",
              imageFile,
            );

        finalImageUrl = SupabaseConstants.downloadUrl + imageRef;
      }

      else if (apiImageUrl != null) {
        finalImageUrl = apiImageUrl;
        finalThumbnailUrl = apiThumbnailUrl ?? apiImageUrl;
      }


      final plantPayload = Plant(
        userId: userId,
        nickname: nickname,
        species: species,
        waterFrequencyDays: frequency,
        lastWatered: lastWatered,
        imageUrl: finalImageUrl,
        thumbnailUrl: finalThumbnailUrl,
        imageName: fileName,
        thumbnailStorageId: thumbnailRef,
        originalImageStorageId: imageRef,

        careGuides: careGuides,
        sunlight: sunlight,
        hardinessZone: hardinessZone
      );

      await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.plants)
          .add(plantPayload.toJson());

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
