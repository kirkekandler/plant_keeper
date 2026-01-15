import 'dart:io';
import 'package:flutter/material.dart';
import 'package:plant_keeper/state/constants/plant_constants.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';
import 'package:plant_keeper/views/components/plant/date_selector_view.dart';
import 'package:plant_keeper/views/components/plant/plant_image_picker_view.dart';

class PlantFormView extends StatefulWidget {
  final Plant? initialPlant;
  final String buttonLabel;
  final Future<void> Function({
  required String nickname,
  required String species,
  required int frequency,
  required DateTime lastWatered,
  File? imageFile,
  }) onSave;

  const PlantFormView({
    super.key,
    this.initialPlant,
    required this.onSave,
    this.buttonLabel = "Save Plant",
  });

  @override
  State<PlantFormView> createState() => _PlantFormViewState();
}

class _PlantFormViewState extends State<PlantFormView> {
  late final TextEditingController nicknameController;
  late final TextEditingController speciesController;
  late double _frequency;
  late DateTime _lastWatered;
  File? _imageFile;
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    nicknameController = TextEditingController(text: widget.initialPlant?.nickname);
    speciesController = TextEditingController(text: widget.initialPlant?.species);
    _frequency = widget.initialPlant?.waterFrequencyDays.toDouble() ?? PlantConstants.waterFrequencyDays.toDouble();
    _lastWatered = widget.initialPlant?.lastWatered ?? DateTime.now();

    nicknameController.addListener(_updateButtonState);
    _updateButtonState();
  }

  @override
  void dispose() {
    nicknameController.dispose();
    speciesController.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {
      isButtonEnabled = nicknameController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PlantImagePickerView(
          selectedImageFile: _imageFile,
          existingImageUrl: widget.initialPlant?.imageUrl,
          onFileChanged: (file) => setState(() => _imageFile = file),
        ),

        const SizedBox(height: 30),

        const Text("Plant Nickname"),
        TextField(
          controller: nicknameController,
          decoration: const InputDecoration(hintText: "e.g. Monty"),
        ),

        const SizedBox(height: 20),
        const Text("Species"),
        TextField(
          controller: speciesController,
          decoration: const InputDecoration(hintText: "e.g. Monstera"),
        ),

        const SizedBox(height: 20),
        DateSelectorView(
          selectedDate: _lastWatered,
          onDateChanged: (date) => setState(() => _lastWatered = date),
        ),

        const SizedBox(height: 20),
        Text("Watering Frequency: ${_frequency.toInt()} days"),
        Slider(
          value: _frequency,
          min: 1, max: 30, divisions: 29,
          activeColor: const Color(0xFF7CA982),
          onChanged: (val) => setState(() => _frequency = val),
        ),

        const Spacer(),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7CA982),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: isButtonEnabled
                ? () {
              FocusManager.instance.primaryFocus?.unfocus();
              widget.onSave(
                nickname: nicknameController.text,
                species: speciesController.text,
                frequency: _frequency.toInt(),
                lastWatered: _lastWatered,
                imageFile: _imageFile,
              );
            }
                : null,
            child: Text(widget.buttonLabel),
          ),
        ),
      ],
    );
  }
}