import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';

import '../../../state/plants/providers/delete_plant_provider.dart';
import '../../constants/strings.dart';
import '../../dialogs/alert_dialog_model.dart';
import '../../dialogs/delete_dialog.dart';

class PlantDetailHeaderView extends ConsumerWidget {
  final Plant plant;

  const PlantDetailHeaderView({super.key, required this.plant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Stack(
      children: [
        SizedBox(
          height: 350,
          width: double.infinity,
          child: Hero(
            tag: plant.id ?? 'plant_img',
            child: plant.imageUrl != null
                ? Image.network(
                    plant.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: Colors.grey[200]),
                  )
                : Container(
                    color: Colors.grey[200],
                    child: const Icon(
                      Icons.local_florist,
                      size: 80,
                      color: Colors.grey,
                    ),
                  ),
          ),
        ),
        Positioned(
          top: 50,
          left: 20,
          child: _circleBtn(icon: Icons.arrow_back, onTap: () => context.pop()),
        ),
        Positioned(
          top: 50,
          right: 20,
          child: Column(
            children: [
              _circleBtn(
                icon: Icons.edit,
                onTap: () {
                  context.push('/edit-plant', extra: plant);
                },
              ),

              const SizedBox(height: 12),

              _circleBtn(
                icon: Icons.delete_outline,
                iconColor: Colors.red,
                onTap: () async {
                  final shouldDeletePlant = await DeleteDialog(
                    titleOfObjectToDelete: Strings.plant,
                  ).present(context);

                  if (shouldDeletePlant ?? false) {
                    var isPlantDeleted = await ref
                        .read(deletePlantProvider.notifier)
                        .deletePlant(plant: plant);

                    if (isPlantDeleted && context.mounted) {
                      context.pop();
                    }
                  }
                }
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _circleBtn({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = Colors.black,
  }) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      child: IconButton(
        icon: Icon(icon, color: iconColor),
        onPressed: onTap,
      ),
    );
  }
}
