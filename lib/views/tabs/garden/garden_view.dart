import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../state/plants/providers/user_plants_provider.dart';
import '../../add_plant/add_plant_view.dart';
import '../../components/plant/plant_card_view.dart';
import '../../constants/app_colors.dart';

class GardenView extends ConsumerWidget {
  const GardenView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plants = ref.watch(userPlantsProvider);

    return Scaffold(
      backgroundColor: Color(0xFFF9F9F9),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Garden',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 26
              ),
            ),
            Text(
              'Keep your plants alive 🌱',
              style: TextStyle(fontSize: 15, color: Color(0xFF707070)),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Icon(Icons.wb_sunny_outlined, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),
      body: plants.when(
        data: (plants) {
          if (plants.isEmpty) {
            return const Center(
              child: Text("No plants yet. Add one! 🌿"),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: plants.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              final plant = plants.elementAt(index);
              return PlantCardView(plant: plant);
            },
          );
        },
        error: (err, stack) => Center(child: Text("Error: $err")),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.secondaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddPlantView()));
        },
      ),
    );
  }
}
