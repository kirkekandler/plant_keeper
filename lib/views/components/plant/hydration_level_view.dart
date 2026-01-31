import 'package:flutter/material.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';

import '../../../state/plants/extensions/plant_status.dart';
import '../../constants/strings.dart';

class HydrationSection extends StatelessWidget {
  final Plant plant;

  const HydrationSection({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    final hydration = plant.hydrationLevel;
    final isThirsty = plant.isThirsty;
    final statusColor = isThirsty ? Colors.red : const Color(0xFF7CA982);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isThirsty ? Strings.thirsty : Strings.hydrationLevel,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: statusColor,
                fontSize: 16,
              ),
            ),
            Text(
              "${(hydration * 100).toInt()}%",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: statusColor,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: hydration,
            minHeight: 10,
            backgroundColor: Colors.grey[200],
            color: statusColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          isThirsty
              ? Strings.waterImmediately
              : "Next watering in ${plant.daysUntilWatering} days",
          style: TextStyle(color: Colors.grey[600], fontSize: 13),
        ),
      ],
    );
  }
}