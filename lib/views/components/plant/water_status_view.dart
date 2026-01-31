import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../state/plants/extensions/plant_status.dart';
import '../../../state/plants/models/plant.dart';
import '../../constants/strings.dart';

class WaterStatusView extends StatelessWidget {
  final Plant plant;

  const WaterStatusView({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    final isThirsty = plant.isThirsty;
    final daysLeft = plant.daysUntilWatering;

    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isThirsty
            ? Colors.red.withValues(alpha: 0.1)
            : const Color(0xFF7CA982).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isThirsty
            ? Strings.thirsty
            : "Water in ${daysLeft > 0 ? daysLeft : 0} days",
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: isThirsty ? Colors.red : const Color(0xFF7CA982),
        ),
      ),
    );
  }
}
