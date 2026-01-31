import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/state/plants/providers/add_plant_provider.dart';
import 'package:plant_keeper/views/components/plant/plant_form_view.dart';
import '../../state/auth/providers/user_id_provider.dart';
import '../../state/plants/models/plant.dart';
import '../constants/strings.dart';

class AddPlantView extends ConsumerWidget {
  final Plant? initialPlant;

  const AddPlantView({super.key, this.initialPlant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.addNewPlant, style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: PlantFormView(
          initialPlant: initialPlant,
          buttonLabel: Strings.savePlant,
          onSave:
              ({
                required nickname,
                required species,
                required frequency,
                required lastWatered,
                imageFile,
              }) async {
                final userId = ref.read(userIdProvider);
                if (userId == null) return;

                final success = await ref
                    .read(addPlantProvider.notifier)
                    .savePlant(
                      userId: userId,
                      nickname: nickname,
                      species: species,
                      frequency: frequency,
                      lastWatered: lastWatered,
                      imageFile: imageFile,

                      apiImageUrl: initialPlant?.imageUrl,
                      apiThumbnailUrl: initialPlant?.thumbnailUrl,

                      careGuides: initialPlant?.careGuides,
                      sunlight: initialPlant?.sunlight,
                      hardinessZone: initialPlant?.hardinessZone,
                    );

                if (success && context.mounted) {
                  context.pop();
                }
              },
        ),
      ),
    );
  }
}
