import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';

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
        backgroundColor: AppColors.tertiary,
        
      ),
      child: ImosysTextWidget(
        text: 'Play Sound',
        color: Colors.white,
        size: 18,
        fontWeight: FontWeight.bold,),
    );
  }
}
