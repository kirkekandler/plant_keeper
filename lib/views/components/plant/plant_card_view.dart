import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/views/components/plant/no_image_view.dart';
import 'package:plant_keeper/views/components/plant/water_status_view.dart';
import '../../../state/plants/models/plant.dart';

class PlantCardView extends StatelessWidget {
  final Plant plant;

  const PlantCardView({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/plant-details', extra: plant);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Hero(
                  tag: plant.id ?? 'plant_img',
                  child: plant.thumbnailUrl != null
                      ? Image.network(
                    plant.thumbnailUrl!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) =>
                        NoImageView(),
                  )
                      : NoImageView(),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.nickname,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 8),

                  WaterStatusView(plant: plant),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
}
