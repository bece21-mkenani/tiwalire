class Animal {
  final String name;
  final String soundPath;
  final List<String> options;

  Animal({
    required this.name,
    required this.soundPath,
    required this.options,
  });
}

class QuizState {
  final int score;
  final int currentQuestionIndex;
  final String? selectedAnswer;
  final bool showFeedback;
  final bool isCorrect;

  QuizState({
    this.score = 0,
    this.currentQuestionIndex = 0,
    this.selectedAnswer,
    this.showFeedback = false,
    this.isCorrect = false,
  });

  QuizState copyWith({
    int? score,
    int? currentQuestionIndex,
    String? selectedAnswer,
    bool? showFeedback,
    bool? isCorrect,
  }) {
    return QuizState(
      score: score ?? this.score,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
      showFeedback: showFeedback ?? this.showFeedback,
      isCorrect: isCorrect ?? this.isCorrect,
    );
  }
}