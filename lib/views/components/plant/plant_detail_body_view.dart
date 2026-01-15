import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:plant_keeper/views/components/plant/plant_detail_header_view.dart';
import 'package:plant_keeper/views/components/plant/plant_info_row.dart';
import 'package:plant_keeper/views/components/plant/water_plant_button.dart';
import '../../../state/plants/models/plant.dart';
import '../../../state/utils/date_formatter.dart';
import 'hydration_level_view.dart';

class PlantDetailBodyView extends StatelessWidget {
  final Plant plant;

  const PlantDetailBodyView({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PlantDetailHeaderView(plant: plant),

              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plant.nickname,
                      style: const TextStyle(
                          fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    if (plant.species != null && plant.species!.isNotEmpty)
                      Text(
                        plant.species!,
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic
                        ),
                      ),

                    const SizedBox(height: 24),

                    HydrationSection(plant: plant),

                    const SizedBox(height: 32),

                    PlantStatsRow(plant: plant),

                    const SizedBox(height: 32),

                    _sectionTitle("Care Instructions"),
                    const SizedBox(height: 8),
                    Text(
                      plant.species != null
                          ? "Keep track of hydration. Ensure consistent watering based on the frequency."
                          : "No specific instructions. Keep soil moist.",
                      style: TextStyle(color: Colors.grey[600], height: 1.5),
                    ),

                    const SizedBox(height: 32),

                    _sectionTitle("Last Watered"),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.check_circle, color: Color(0xFF7CA982),
                            size: 20),
                        const SizedBox(width: 12),
                        Text(
                          DateFormatter.format(plant.lastWatered),
                          style: TextStyle(
                              color: Colors.grey[800], fontSize: 16),
                        ),
                      ],
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
        ),

        Positioned(
          left: 20,
          right: 20,
          bottom: 30,
          child: WaterPlantButton(plantId: plant.id ?? ''),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
