import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/playGames/animal_sounds/models/quiz_model.dart';

class AnswerButton extends StatelessWidget {
  final String option;
  final QuizState state;
  final Animal currentAnimal;
  final VoidCallback? onPressed;

  const AnswerButton({
    super.key,
    required this.option,
    required this.state,
    required this.currentAnimal,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _getButtonColor(),
          minimumSize: const Size(double.infinity, 50),
        ),
        child: ImosysTextWidget(
          text: option,
          color: Colors.black,
          size: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color? _getButtonColor() {
    if (!state.showFeedback) return null;
    if (option == currentAnimal.name) return Colors.green;
    if (option == state.selectedAnswer && !state.isCorrect) return Colors.red;
    return null;
  }
}