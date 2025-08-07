import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/playGames/animal_sounds/providers/quiz_provider.dart';
import '../widgets/answer_button.dart';
import '../widgets/feedback_text.dart';
import '../widgets/play_sound_button.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  void initState() {
    super.initState();
    // Play first sound when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<QuizProvider>(context, listen: false).playCurrentSound();
    });
  }

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);
    final state = quizProvider.state;
    final currentAnimal = quizProvider.animals[state.currentQuestionIndex];

    // Show completion dialog when quiz ends
    if (state.currentQuestionIndex == quizProvider.animals.length - 1 &&
        state.showFeedback) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const ImosysTextWidget(text: 'Quiz Completed!', size: 20),
            content: ImosysTextWidget(
              text: 'Your final score is ${state.score}%',
              size: 16,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  quizProvider.resetQuiz();
                },
                child: ImosysTextWidget(text: 'Play Again'),
              ),
            ],
          ),
        );
      });
    }

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        iconTheme: IconThemeData(color: Colors.white),
        title: ImosysTextWidget(
          text: 'Animal Sound Quiz',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 12.0,
          bottom: 12.0,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: ImosysTextWidget(
                text: 'Guess the animal sound!',
                align: TextAlign.center,
                size: 20,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 34, right: 34),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ImosysTextWidget(
                    text:
                        'Question ${state.currentQuestionIndex + 1}/${quizProvider.animals.length}',
                    size: 20,
                  ),
                  ImosysTextWidget(
                    text: ' ( Score: ${state.score}%)',
                    size: 20,
                    color: Colors.green,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ...currentAnimal.options.map<Widget>((option) {
              return AnswerButton(
                option: option,
                state: state,
                currentAnimal: currentAnimal,
                onPressed: quizProvider.isProcessing
                    ? null
                    : () => quizProvider.checkAnswer(option),
              );
            }),
            const SizedBox(height: 20),
            PlaySoundButton(
              onPressed: quizProvider.isProcessing
                  ? null
                  : () => quizProvider.playCurrentSound(),
              isProcessing: quizProvider.isProcessing,
            ),
            const SizedBox(height: 20),
            FeedbackText(state: state),
          ],
        ),
      ),
    );
  }
}
