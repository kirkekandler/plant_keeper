import 'package:flutter/material.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';

class PlantCareInstructionsView extends StatelessWidget {
  final Plant plant;

  const PlantCareInstructionsView({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    if (plant.careGuides != null && plant.careGuides!.isNotEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: plant.careGuides!.entries.map((entry) {
          return _buildSection(
            title: _capitalize(entry.key),
            content: entry.value,
          );
        }).toList(),
      );
    }

    return _buildSection(
      title: "Care Instructions",
      content: "No specific instructions available. Keep the soil moist and check your plant regularly.",
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(color: Colors.grey[600], height: 1.5, fontSize: 15),
          ),
        ],
      ),
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return "${text[0].toUpperCase()}${text.substring(1)}";
  }
}