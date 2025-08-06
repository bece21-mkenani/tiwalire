import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/playGames/animal_sounds/providers/quiz_provider.dart';
import '../widgets/answer_button.dart';
import '../widgets/feedback_text.dart';
import '../widgets/play_sound_button.dart';
import '../widgets/score_display.dart';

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
            title: const ImosysTextWidget(text:  'Quiz Completed!'),
            content: ImosysTextWidget(text: 'Your final score is ${state.score}'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  quizProvider.resetQuiz();
                },
                child: const Text('Play Again'),
              ),
            ],
          ),
        );
      });
    }

    return Scaffold(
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
        actions: [
          ScoreDisplay(score: state.score),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
             const Spacer(),
            Text(
              'Question ${state.currentQuestionIndex + 1}/${quizProvider.animals.length}',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),
            PlaySoundButton(
              onPressed: quizProvider.isProcessing
                  ? null
                  : () => quizProvider.playCurrentSound(),
              isProcessing: quizProvider.isProcessing,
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
            FeedbackText(state: state),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.orange[400],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: ImosysTextWidget(
                    text: 'Tap play button and select the correct animal sound',
                    size: 18,
                    color: Colors.white,
                    align: TextAlign.center,
                    
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}