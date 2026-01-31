import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plant_keeper/state/plants/providers/water_plant_provider.dart';

import '../../constants/strings.dart';

class WaterPlantButton extends ConsumerWidget {
  final String plantId;
  const WaterPlantButton({super.key, required this.plantId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        icon: const Icon(Icons.water_drop, color: Colors.white),

        label: Text(Strings.waterNow, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),

        onPressed: () async {
          final success = await ref.read(waterPlantProvider.notifier).waterPlant(plantId);

          if (success && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text(Strings.plantWatered)));
          }
        },
      ),
    );
  }
}