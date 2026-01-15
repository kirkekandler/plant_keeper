import 'package:flutter/material.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';

class PlantStatsRow extends StatelessWidget {
  final Plant plant;

  const PlantStatsRow({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildInfoCard(
          icon: Icons.water_drop,
          label: "Frequency",
          value: "Every ${plant.waterFrequencyDays} days",
        ),
        // Siia lisa hiljem tingimuslikult Light ja Temp, kui API on olemas
      ],
    );
  }

  Widget _buildInfoCard({required IconData icon, required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.orange, size: 28),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    );
  }
}