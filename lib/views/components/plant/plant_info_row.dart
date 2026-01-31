import 'package:flutter/material.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';

import '../../constants/strings.dart';

class PlantStatsRow extends StatelessWidget {
  final Plant plant;

  const PlantStatsRow({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: _infoCard(
            icon: Icons.water_drop,
            label: Strings.frequency,
            value: "Every ${plant.waterFrequencyDays} days",
            color: const Color(0xFF2D75FF),
          ),
        ),
        if (plant.sunlight != null && plant.sunlight!.isNotEmpty) ...[
          const SizedBox(width: 12),
          Expanded(
            child: _infoCard(
              icon: Icons.wb_sunny_rounded,
              label: Strings.sunlight,
              value: _formatListValue(plant.sunlight!),
              color: Colors.orange,
            ),
          ),
        ],
        if (plant.hardinessZone != null) ...[
          const SizedBox(width: 12),
          Expanded(
            child: _infoCard(
              icon: Icons.thermostat,
              label: Strings.hardiness,
              value: "Zone ${plant.hardinessZone}",
              color: Colors.redAccent,
            ),
          ),
        ],
      ],
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    );
  }

  String _formatListValue(List<String> values) {
    if (values.isEmpty) return "-";
    String first = values.first;
    if (first.length > 1) {
      return "${first[0].toUpperCase()}${first.substring(1)}";
    }
    return first;
  }
}
