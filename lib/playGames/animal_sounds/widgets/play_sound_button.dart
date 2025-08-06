import 'package:flutter/material.dart';

class PlaySoundButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isProcessing;

  const PlaySoundButton({
    super.key,
    required this.onPressed,
    required this.isProcessing,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isProcessing ? null : onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      ),
      child: const Text('Play Sound'),
    );
  }
}