import 'package:flutter/material.dart';

import '../../constants/strings.dart';

class SearchEmptyStateView extends StatelessWidget {
  const SearchEmptyStateView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.search_off, size: 60, color: Colors.grey),
          SizedBox(height: 10),
          Text(
            Strings.noPlantsFound,
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          Text(
            "Try 'Rose', 'Fern' or 'Tulip'.",
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}