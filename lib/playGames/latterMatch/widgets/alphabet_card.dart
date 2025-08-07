import 'package:flutter/material.dart';
import 'package:tiwalire/constants/app_colors.dart';

class AlphabetCard extends StatelessWidget {
  final String letter;
  final bool isMatched;
  final bool isSelected;
  final bool isVisible;
  final VoidCallback onTap;

  const AlphabetCard({
    super.key,
    required this.letter,
    required this.isMatched,
    required this.isSelected,
    required this.isVisible,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) {
      return const SizedBox.shrink();
    }

    return AnimatedScale(
      duration: const Duration(milliseconds: 200),
      scale: isSelected ? 1.1 : 1.0,
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          color: _getCardColor(),
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                letter,
                key: ValueKey(isMatched),
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: _getTextColor(),
                  shadows: [
                    Shadow(
                      blurRadius: 2,
                      color: Colors.black.withOpacity(0.3),
                      offset: const Offset(1, 1),
                )],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getCardColor() {
    if (isMatched) return Colors.green.shade300;
    if (isSelected) return Colors.blue.shade300;
    return Colors.white;
  }

  Color _getTextColor() {
    if (isMatched) return Colors.white;
    return AppColors.tertiary;
  }
}
  