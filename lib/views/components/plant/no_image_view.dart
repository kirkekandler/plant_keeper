import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NoImageView extends StatelessWidget {
  const NoImageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],
      width: double.infinity,
      child: Icon(
        Icons.local_florist,
        color: Colors.grey[400],
        size: 40,
      ),
    );
  }
}
