import 'dart:io';
import 'package:flutter/material.dart';
import 'package:plant_keeper/state/constants/plant_constants.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';
import 'package:plant_keeper/views/components/plant/date_selector_view.dart';
import 'package:plant_keeper/views/components/plant/plant_image_picker_view.dart';
import 'package:plant_keeper/views/constants/app_colors.dart';

import '../../constants/numbers.dart';
import '../../constants/strings.dart';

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
    this.buttonLabel = Strings.savePlant,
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
    double rawFrequency = widget.initialPlant?.waterFrequencyDays.toDouble() ??
        PlantConstants.waterFrequencyDays.toDouble();
    _frequency = rawFrequency.clamp(Numbers.sliderMinValue, Numbers.sliderMaxValue);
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
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PlantImagePickerView(
            selectedImageFile: _imageFile,
            existingImageUrl: widget.initialPlant?.imageUrl,
            onFileChanged: (file) => setState(() => _imageFile = file),
          ),
      
          const SizedBox(height: 30),

          _buildLabel(Strings.plantNickname),
          _buildTextField(
            controller: nicknameController,
            hint: Strings.plantNicknameHint,
          ),
      
          const SizedBox(height: 25),
          _buildLabel(Strings.plantSpecies),
          _buildTextField(
            controller: speciesController,
            hint: Strings.plantSpeciesHint,
          ),
      
          const SizedBox(height: 25),
          _buildLabel(Strings.lastWatered),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(20),
            ),
            child: DateSelectorView(
              selectedDate: _lastWatered,
              onDateChanged: (date) => setState(() => _lastWatered = date),
            ),
          ),
      
          const SizedBox(height: 25),
          Text("Watering Frequency: ${_frequency.toInt()} days"),
          Slider(
            value: _frequency,
            min: Numbers.sliderMinValue, max: Numbers.sliderMaxValue, divisions: Numbers.sliderDivisions,
            activeColor: const Color(0xFF7CA982),
            onChanged: (val) => setState(() => _frequency = val),
          ),

          const SizedBox(height: 50),
      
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
              child: Text(widget.buttonLabel, style: const TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.primaryColor, width: 1.5),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}