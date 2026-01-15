import 'package:flutter/material.dart';

class PlantSearchResultTileView extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onTap;

  const PlantSearchResultTileView({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final imageMap = item['default_image'];
    String? thumbUrl;

    if (imageMap != null && imageMap is Map) {
      thumbUrl = imageMap['thumbnail'] ?? imageMap['original_url'];
    }

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: Colors.grey[200],
        backgroundImage: thumbUrl != null ? NetworkImage(thumbUrl) : null,
        child: thumbUrl == null
            ? const Icon(Icons.local_florist, color: Colors.grey)
            : null,
      ),
      title: Text(
        item['common_name'] ?? 'Unknown',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        (item['scientific_name'] as List?)?.first ?? '',
        style: const TextStyle(fontStyle: FontStyle.italic),
      ),
      onTap: onTap,
    );
  }
}