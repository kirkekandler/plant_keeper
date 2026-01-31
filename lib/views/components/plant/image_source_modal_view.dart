import 'dart:io';
import 'package:flutter/material.dart';

import '../../../state/plants/helpers/image_picker_helper.dart';
import '../../constants/strings.dart';

class ImageSourceModalView extends StatelessWidget {
  const ImageSourceModalView({super.key});

  static Future<File?> show(BuildContext context) async {
    return await showModalBottomSheet<File?>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const ImageSourceModalView(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            Strings.addPhoto,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(Icons.image),
                iconSize: 50,
                onPressed: () async {
                  final file = await ImagePickerHelper.pickImageFromGallery();
                  if (context.mounted) {
                    Navigator.pop(context, file);
                  }
                },
              ),
              IconButton(
                icon: const Icon(Icons.add_a_photo),
                iconSize: 50,
                onPressed: () async {
                  final file = await ImagePickerHelper.pickImageFromCamera();
                  if (context.mounted) {
                    Navigator.pop(context, file);
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

}