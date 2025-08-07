class BalloonGameState {
  final int targetNumber;
  final int score;
  final int balloonsPopped;
  final bool showFeedback;
  final bool isCorrect;

  BalloonGameState({
    required this.targetNumber,
    required this.score,
    required this.balloonsPopped,
    required this.showFeedback,
    required this.isCorrect,
  });

  BalloonGameState copyWith({
    int? targetNumber,
    int? score,
    int? balloonsPopped,
    bool? showFeedback,
    bool? isCorrect,
  }) {
    return BalloonGameState(
      targetNumber: targetNumber ?? this.targetNumber,
      score: score ?? this.score,
      balloonsPopped: balloonsPopped ?? this.balloonsPopped,
      showFeedback: showFeedback ?? this.showFeedback,
      isCorrect: isCorrect ?? this.isCorrect,
    );
  }
}