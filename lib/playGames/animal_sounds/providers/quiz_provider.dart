import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:tiwalire/playGames/animal_sounds/models/quiz_model.dart';

class QuizProvider with ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  QuizState _state = QuizState(
    currentQuestionIndex: 0,
    score: 0,
    selectedAnswer: null,
    showFeedback: false,
    isCorrect: false,
  );
  bool _isProcessing = false;
  Timer? _feedbackTimer;

  final List<Animal> animals = [
    Animal(
      name: 'Cat',
      soundPath: 'sounds/cat_meow.mp3',
      options: ['Lion', 'Cat', 'Elephant', 'Frog'],
    ),
    Animal(
      name: 'Cow',
      soundPath: 'sounds/cow_moo.mp3',
      options: ['Sheep', 'Cow', 'Goat', 'Horse'],
    ),
    Animal(
      name: 'Lion',
      soundPath: 'sounds/lion_roar.mp3',
      options: ['Tiger', 'Bear', 'Lion', 'Wolf'],
    ),
    Animal(
      name: 'Bird',
      soundPath: 'sounds/bird_chirp.mp3',
      options: ['Duck', 'Owl', 'Bird', 'Chicken'],
    ),
    Animal(
      name: 'Donkey',
      soundPath: 'sounds/donkey_bray.mp3',
      options: ['Donkey', 'Horse', 'Mule', 'Zebra'],
    ),
    Animal(
      name: 'Goat',
      soundPath: 'sounds/goat_bleat.mp3',
      options: ['Goat', 'Sheep', 'Cow', 'Pig'],
    ),
    Animal(
      name: 'Chicken',
      soundPath: 'sounds/chicken_cluck.mp3',
      options: ['Duck', 'Owl', 'Bird', 'Chicken'],
    ),
    Animal(
      name: 'Pig',
      soundPath: 'sounds/pig_oink.mp3',
      options: ['Elephant', 'Pig', 'Hippo', 'Giraffe'],
    ),
    Animal(
      name: 'Duck',
      soundPath: 'sounds/duck_quack.mp3',
      options: ['Duck', 'Goose', 'Swan', 'Pelican'],
    ),
    Animal(
      name: 'Dog',
      soundPath: 'sounds/dog_barks.mp3',
      options: ['Dog', 'Cat', 'Cow', 'Bird'],
    ),
  ];

  QuizState get state => _state;
  bool get isProcessing => _isProcessing;

  Future<void> _playSound(String path) async {
    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(path));
    } catch (e) {
      debugPrint("Error playing sound: $e");
    }
  }

  Future<void> playCurrentSound() async {
    if (_isProcessing) return;
    await _playSound(animals[_state.currentQuestionIndex].soundPath);
  }

  Future<void> checkAnswer(String answer) async {
    if (_isProcessing) return;

    _isProcessing = true;
    notifyListeners();

    final isCorrect = answer == animals[_state.currentQuestionIndex].name;

    // Play feedback sound
    await _playSound(
      isCorrect ? 'sounds/correctanswer.mp3' : 'sounds/wronganswer.mp3',
    );

    _state = QuizState(
      currentQuestionIndex: _state.currentQuestionIndex,
      score: isCorrect ? _state.score + 10 : _state.score,
      selectedAnswer: answer,
      showFeedback: true,
      isCorrect: isCorrect,
    );
    notifyListeners();

    // Clear feedback after delay and move to next question
    _feedbackTimer?.cancel();
    _feedbackTimer = Timer(const Duration(seconds: 2), () {
      _nextQuestion();
    });
  }

  Future<void> _nextQuestion() async {
    final nextIndex = _state.currentQuestionIndex < animals.length - 1
        ? _state.currentQuestionIndex + 1
        : 0;

    _state = QuizState(
      currentQuestionIndex: nextIndex,
      score: _state.score,
      selectedAnswer: null,
      showFeedback: false,
      isCorrect: false,
    );
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));
    await playCurrentSound();
    _isProcessing = false;
    notifyListeners();
  }

  void resetQuiz() {
    _state = QuizState(
      currentQuestionIndex: 0,
      score: 0,
      selectedAnswer: null,
      showFeedback: false,
      isCorrect: false,
    );
    _isProcessing = false;
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) => playCurrentSound());
  }

  @override
  void dispose() {
    _feedbackTimer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }
}
