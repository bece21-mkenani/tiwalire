import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import '../models/quiz_model.dart';

class FeedbackText extends StatelessWidget {
  final QuizState state;

  const FeedbackText({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    if (!state.showFeedback) return const SizedBox.shrink();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(45),
          ),
          content: ImosysTextWidget(
            text: state.isCorrect ? 'Correct! +10 points' : 'Wrong answer!',
            align: TextAlign.center,
            size: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          backgroundColor: state.isCorrect ? Colors.green : Colors.red,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.symmetric(horizontal: 40, vertical: MediaQuery.of(context).size.height / 2.5),
        ),
      );
    });

        return const SizedBox.shrink();
      }
    }