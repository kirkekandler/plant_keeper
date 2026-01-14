import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plant_keeper/state/plants/providers/add_plant_provider.dart';
import '../../state/auth/providers/user_id_provider.dart';
import '../../typedef/user_id.dart';
import '../components/plant/date_selector_view.dart';
import '../components/plant/image_source_modal_view.dart';

class AddPlantView extends ConsumerStatefulWidget {
  const AddPlantView({super.key});

  @override
  ConsumerState<AddPlantView> createState() => _AddPlantViewState();
}

class _AddPlantViewState extends ConsumerState<AddPlantView> {
  late final TextEditingController nicknameController;
  late final TextEditingController speciesController;
  double _frequency = 7;
  File? _imageFile;
  DateTime _lastWatered = DateTime.now();
  bool isAddButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    nicknameController = TextEditingController();
    speciesController = TextEditingController();
    nicknameController.addListener(_updateAddButtonState);
  }

  @override
  void dispose() {
    nicknameController.dispose();
    speciesController.dispose();
    super.dispose();
  }

  void _updateAddButtonState() {
    setState(() {
      isAddButtonEnabled = nicknameController.text.isNotEmpty;
    });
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
              child: GestureDetector(
                onTap: () async {
                  final File? selectedFile = await ImageSourceModalView.show(
                    context,
                  );

                  if (selectedFile != null) {
                    setState(() {
                      _imageFile = selectedFile;
                    });
                  }
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    shape: BoxShape.circle,
                    image: _imageFile != null
                        ? DecorationImage(
                            image: FileImage(_imageFile!),
                            fit: BoxFit.cover,
                          )
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: _imageFile == null
                      ? const Icon(
                          Icons.camera_alt,
                          color: Colors.grey,
                          size: 40,
                        )
                      : null,
                ),
              ),
            ),
            SizedBox(height: 30),

            Text("Plant Nickname"),
            TextField(
              controller: nicknameController,
              decoration: InputDecoration(hintText: "e.g. Monty"),
            ),

            SizedBox(height: 20),
            Text("Species"),
            TextField(
              controller: speciesController,
              decoration: InputDecoration(hintText: "e.g. Monstera"),
            ),

            SizedBox(height: 20),

            DateSelectorView(
              selectedDate: _lastWatered,
              onDateChanged: (newDate) {
                setState(() {
                  _lastWatered = newDate;
                });
              },
            ),
            SizedBox(height: 20),

            Text("Watering Frequency: ${_frequency.toInt()} days"),
            Slider(
              value: _frequency,
              min: 1,
              max: 30,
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
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: isAddButtonEnabled
                    ? () async {
                        FocusManager.instance.primaryFocus?.unfocus();

                        final UserId? userId = ref.read(userIdProvider);
                        if (userId == null) {
                          return;
                        }

                        final bool isSaved = await ref
                            .read(addPlantProvider.notifier)
                            .savePlant(
                              userId: userId,
                              nickname: nicknameController.text,
                              species: speciesController.text,
                              frequency: _frequency.toInt(),
                              lastWatered: _lastWatered,
                              imageFile: _imageFile,
                            );
                        if (isSaved && context.mounted) {
                          context.pop();
                        }
                      }
                    : null,
                child: Text("Save Plant"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
