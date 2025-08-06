import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import '../models/quiz_model.dart';

class FeedbackText extends StatelessWidget {
  final QuizState state;

  const FeedbackText({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    if (!state.showFeedback) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ImosysTextWidget(
        text: state.isCorrect ? 'Correct! +10 points' : 'Wrong answer!',
        size: 18,
        color: state.isCorrect ? Colors.green : Colors.red,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}