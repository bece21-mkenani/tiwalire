import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/alphabet_model.dart';

class AlphabetProvider with ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  AlphabetGameState _state = AlphabetGameState(
    alphabetPairs: _generateAlphabetPairs(),
    score: 0,
    attempts: 0,
  );
  
  Timer? _feedbackTimer;

  static List<AlphabetPair> _generateAlphabetPairs() {
    final pairs = <AlphabetPair>[];
    final letters = List.generate(26, (index) => index);
    letters.shuffle();

    // Create 10 matching pairs (each pair appears twice)
    for (var i in letters.take(10)) {
      final uppercase = String.fromCharCode(65 + i);
      final lowercase = String.fromCharCode(97 + i);
      pairs.add(AlphabetPair(uppercase: uppercase, lowercase: lowercase));
      pairs.add(AlphabetPair(uppercase: uppercase, lowercase: lowercase));
    }
    
    return pairs..shuffle();
  }

  AlphabetGameState get state => _state;

  void selectLetter(String letter) {
    if (_state.showFeedback) return;
    
    // First selection
    if (_state.selectedLetter == null) {
      _state = _state.copyWith(selectedLetter: letter);
      notifyListeners();
      return;
    }
     // Deselect if same letter tapped again
    if (_state.selectedLetter == letter) {
      _state = _state.copyWith(selectedLetter: null);
      notifyListeners();
      return;
    }
    
    // Attempt match
    _attemptMatch(_state.selectedLetter!, letter);
  }

  Future<void> _attemptMatch(String firstLetter, String secondLetter) async {
    final isMatch = firstLetter.toLowerCase() == secondLetter.toLowerCase();
    
    // Play sound
    await _playSound(isMatch ? 'sounds/correctanswer.mp3' : 'sounds/wronganswer.mp3');
    if (isMatch) {
      resetGame();
    } else {       // my definition of resetGame
      resetGame();
    }

    // Update state
    _state = _state.copyWith(
      feedbackMessage: isMatch ? "Great job! 🎉" : " oops! Try again!",
      showFeedback: true,
      score: isMatch ? _state.score + 10 : _state.score,
      attempts: _state.attempts + 1,
      selectedLetter: null,
    );
    notifyListeners();
    
    // Reset after delay
    _feedbackTimer?.cancel();
    _feedbackTimer = Timer(const Duration(seconds: 1), () {
      _state = _state.copyWith(
        alphabetPairs: _generateAlphabetPairs(),
        showFeedback: false,
      );
      notifyListeners();
    });
  }

  Future<void> _playSound(String path) async {
    try {
      await _audioPlayer.play(AssetSource(path));
    } catch (e) {
      debugPrint("Sound error: $e");
    }
  }

  void resetGame() {
    _state = AlphabetGameState(
      alphabetPairs: _generateAlphabetPairs(),
      score: _state.score,
      attempts: _state.attempts,
    );
    notifyListeners();
  }

  @override
  void dispose() {
    _feedbackTimer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }
}