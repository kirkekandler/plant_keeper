import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';
import 'package:plant_keeper/state/plants/providers/edit_plant_provider.dart';
import 'package:plant_keeper/views/components/plant/plant_form_view.dart';

import '../constants/strings.dart';

class EditPlantView extends ConsumerWidget {
  final Plant plant;

  const EditPlantView({super.key, required this.plant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(Strings.editPlant, style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: PlantFormView(
          initialPlant: plant,
          buttonLabel: Strings.updatePlant,
          onSave:
              ({
                required nickname,
                required species,
                required frequency,
                required lastWatered,
                imageFile,
              }) async {
                final success = await ref
                    .read(editPlantProvider.notifier)
                    .updatePlant(
                      plantId: plant.id!,
                      userId: plant.userId,
                      nickname: nickname,
                      species: species,
                      frequency: frequency,
                      lastWatered: lastWatered,
                      newImageFile: imageFile,
                      oldImageStorageId: plant.originalImageStorageId,
                      oldThumbnailStorageId: plant.thumbnailStorageId,
                    );

                if (success && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text(Strings.plantUpdated)),
                  );
                  context.pop();
                }
              },
        ),
      ),
    );
  }
}
