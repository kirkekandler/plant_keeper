import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../state/plants/providers/user_plants_provider.dart';
import '../../components/plant/plant_card_view.dart';
import '../../constants/strings.dart';

class GardenView extends ConsumerWidget {
  const GardenView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plants = ref.watch(userPlantsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            Strings.myGarden,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
        centerTitle: false,
        elevation: 4,
        backgroundColor: const Color(0xFF7CA982),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.wb_sunny_outlined, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: plants.when(
                data: (data) {
                  if (data.isEmpty) {
                    return const Center(child: Text(Strings.noPlantsYet));
                  }
                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: data.length,
                    itemBuilder: (context, index) =>
                        PlantCardView(plant: data.elementAt(index)),
                  );
                },
                error: (e, s) => Center(child: Text("Error: $e")),
                loading: () => const Center(
                  child: CircularProgressIndicator(color: Color(0xFF7CA982)),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF7CA982),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => context.push('/add-plant'),
      ),
    );
  }
}
