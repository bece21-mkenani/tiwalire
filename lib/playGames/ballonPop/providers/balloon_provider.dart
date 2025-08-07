import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:tiwalire/playGames/ballonPop/models/balloon_model.dart';

class BalloonProvider with ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  BalloonGameState _state = BalloonGameState(
    targetNumber: 1,
    score: 0,
    balloonsPopped: 0,
    showFeedback: false,
    isCorrect: false,
  );
  Timer? _feedbackTimer;

  BalloonGameState get state => _state;

  Future<void> _playSound(String path) async {
    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(path));
    } catch (e) {
      debugPrint("Error playing sound: $e");
    }
  }

  void generateNewTarget() {
    final random = Random();
    _state = _state.copyWith(
      targetNumber: random.nextInt( 15) + 1, // Numbers 1-10
      balloonsPopped: 0,
      showFeedback: false,
    );
    notifyListeners();
  }

  Future<void> popBalloon(int number) async {
    final isCorrect = number == _state.targetNumber;
    
    // Play sound
    await _playSound(isCorrect ? 'sounds/correctanswer.mp3' : 'sounds/wronganswer.mp3');

    _state = _state.copyWith(
      balloonsPopped: _state.balloonsPopped + 1,
      showFeedback: true,
      isCorrect: isCorrect,
      score: isCorrect ? _state.score + 10 : _state.score,
    );
    notifyListeners();

    if (isCorrect) {
      _feedbackTimer?.cancel();
      _feedbackTimer = Timer(const Duration(seconds: 1), () {
        generateNewTarget();
      });
    }
  }

  void resetGame() {
    _state = BalloonGameState(
      targetNumber: 1,
      score: 0,
      balloonsPopped: 0,
      showFeedback: false,
      isCorrect: false,
    );
    notifyListeners();
    generateNewTarget();
  }

  @override
  void dispose() {
    _feedbackTimer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }
}