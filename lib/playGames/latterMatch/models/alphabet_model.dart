class AlphabetPair {
  final String uppercase;
  final String lowercase;
  bool isMatched;
  bool isVisible;

  AlphabetPair({
    required this.uppercase,
    required this.lowercase,
    this.isMatched = false,
    this.isVisible = true,
  });

  AlphabetPair copyWith({
    String? uppercase,
    String? lowercase,
    bool? isMatched,
    bool? isVisible,
  }) {
    return AlphabetPair(
      uppercase: uppercase ?? this.uppercase,
      lowercase: lowercase ?? this.lowercase,
      isMatched: isMatched ?? this.isMatched,
      isVisible: isVisible ?? this.isVisible,
    );
  }
}

class AlphabetGameState {
  final List<AlphabetPair> alphabetPairs;
  final int score;
  final int attempts;
  final String? selectedLetter;
  final String? feedbackMessage;
  final bool showFeedback;

  AlphabetGameState({
    required this.alphabetPairs,
    this.score = 0,
    this.attempts = 0,
    this.selectedLetter,
    this.feedbackMessage,
    this.showFeedback = false,
  
  });

  AlphabetGameState copyWith({
    List<AlphabetPair>? alphabetPairs,
    int? score,
    int? attempts,
    String? selectedLetter,
    String? feedbackMessage,
    bool? showFeedback,
  }) {
    return AlphabetGameState(
      alphabetPairs: alphabetPairs ?? this.alphabetPairs,
      score: score ?? this.score,
      attempts: attempts ?? this.attempts,
      selectedLetter: selectedLetter ?? this.selectedLetter,
      feedbackMessage: feedbackMessage ?? this.feedbackMessage,
      showFeedback: showFeedback ?? this.showFeedback,
    );
  }
}