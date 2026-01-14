import 'dart:io';
import 'package:flutter/material.dart';

class PlantImagePickerView extends StatelessWidget {
  final File? imageFile;
  final VoidCallback onTap;

  const PlantImagePickerView({
    super.key,
    required this.imageFile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            shape: BoxShape.circle,
            image: imageFile != null
                ? DecorationImage(
              image: FileImage(imageFile!),
              fit: BoxFit.cover,
            )
                : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: imageFile == null
              ? Icon(Icons.camera_alt, color: Colors.grey[400], size: 40)
              : null,
        ),
      ),
    );
  }
}