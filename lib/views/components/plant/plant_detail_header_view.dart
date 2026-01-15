import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';

class PlantDetailHeaderView extends StatelessWidget {
  final Plant plant;

  const PlantDetailHeaderView({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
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
              errorBuilder: (_, __, ___) => Container(color: Colors.grey[200]),
            )
                : Container(
              color: Colors.grey[200],
              child: const Icon(Icons.local_florist, size: 80, color: Colors.grey),
            ),
          ),
        ),
        Positioned(
          top: 50, left: 20,
          child: _buildCircleBtn(
            icon: Icons.arrow_back,
            onTap: () => context.pop(),
          ),
        ),
        Positioned(
          top: 50, right: 20,
          child: _buildCircleBtn(
            icon: Icons.edit,
            onTap: () { context.push('/edit-plant', extra: plant); },
          ),
        ),
      ],
    );
  }

  Widget _buildCircleBtn({required IconData icon, required VoidCallback onTap}) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      child: IconButton(
        icon: Icon(icon, color: Colors.black),
        onPressed: onTap,
      ),
    );
  }
}