import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/state/plants/providers/plant_upload_provider.dart';

import '../../state/auth/providers/user_id_provider.dart';
import '../../state/plants/models/plant.dart';
import '../../typedef/user_id.dart';

class AddPlantView extends ConsumerStatefulWidget {
  const AddPlantView({super.key});

  @override
  ConsumerState<AddPlantView> createState() => _AddPlantViewState();
}

class _AddPlantViewState extends ConsumerState<AddPlantView> {
  late final TextEditingController nicknameController;
  late final TextEditingController speciesController;
  double _frequency = 7;

  @override
  void initState() {
    super.initState();
    nicknameController = TextEditingController();
    speciesController = TextEditingController();
  }

  @override
  void dispose() {
    nicknameController.dispose();
    speciesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Plant", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 100, height: 100,
                decoration: BoxDecoration(color: Colors.grey[200], shape: BoxShape.circle),
                child: Icon(Icons.camera_alt, color: Colors.grey),
              ),
            ),
            SizedBox(height: 30),

            Text("Plant Nickname"),
            TextField(controller: nicknameController, decoration: InputDecoration(hintText: "e.g. Monty")),

            SizedBox(height: 20),
            Text("Species"),
            TextField(controller: speciesController, decoration: InputDecoration(hintText: "e.g. Monstera")),

            SizedBox(height: 20),
            Text("Watering Frequency: ${_frequency.toInt()} days"),
            Slider(
              value: _frequency,
              min: 1, max: 30,
              divisions: 29,
              activeColor: Color(0xFF7CA982),
              onChanged: (val) => setState(() => _frequency = val),
            ),

            Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF7CA982),
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () async {

                  FocusManager.instance.primaryFocus?.unfocus();

                  final UserId? userId = ref.read(userIdProvider);
                  if (userId == null) {
                    return;
                  }

                  final bool isSaved = await ref
                      .read(plantUploadProvider.notifier)
                      .savePlant(
                    userId: userId,
                    nickname: nicknameController.text,
                    species: speciesController.text,
                    frequency: _frequency.toInt(),
                  );
                  if (isSaved && context.mounted) {
                    context.pop();
                  }
                },
                child: Text("Save Plant"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
