import 'dart:io';
import 'package:flutter/material.dart';

import 'image_source_modal_view.dart';

class PlantImagePickerView extends StatefulWidget {
  final File? selectedImageFile;
  final String? existingImageUrl;
  final ValueChanged<File> onFileChanged;

  const PlantImagePickerView({
    super.key,
    this.selectedImageFile,
    this.existingImageUrl,
    required this.onFileChanged,
  });

  @override
  State<PlantImagePickerView> createState() => _PlantImagePickerViewState();
}

class _PlantImagePickerViewState extends State<PlantImagePickerView> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () async {
          final File? file = await ImageSourceModalView.show(context);
          if (file != null) {
            widget.onFileChanged(file);
          }
        },
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: ClipOval(
            child: _imageContent(),
          ),
        ),
      ),
    );
  }

  Widget _imageContent() {
    if (widget.selectedImageFile != null) {
      return Image.file(widget.selectedImageFile!, fit: BoxFit.cover);
    }
    if (widget.existingImageUrl != null) {
      return Image.network(
        widget.existingImageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(Icons.error),
      );
    }
    return const Icon(Icons.camera_alt, color: Colors.grey, size: 40);
  }

}
