import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

class BottomLabel extends StatelessWidget {
  final String text;

  const BottomLabel({super.key, required this.text});

  @Preview(name: 'BottomLabel')
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.grey.shade800,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
