import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';
import '../../state/plants/providers/single_plant_provider.dart';
import '../components/plant/plant_detail_body_view.dart';

class PlantDetailView extends ConsumerWidget {
  final Plant plant;

  const PlantDetailView({super.key, required this.plant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final livePlant = ref.watch(singlePlantProvider(plant.id!));

    return Scaffold(
      backgroundColor: Colors.white,
      body: PlantDetailBodyView(plant: livePlant ?? plant),
    );
  }
}
