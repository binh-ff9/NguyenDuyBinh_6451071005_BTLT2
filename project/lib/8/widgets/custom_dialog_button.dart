import 'package:flutter/material.dart';

class CustomDialogButton extends StatelessWidget {
  final VoidCallback onPressed;

  const CustomDialogButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('ElevatedButton', style: TextStyle(fontSize: 16)),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade50, // Nền xanh nhạt
            foregroundColor: Colors.blue.shade700, // Chữ xanh đậm
            elevation: 0,
          ),
          child: const Text('SHOW DIALOG'),
        ),
      ],
    );
  }
}
