import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:tiwalire/playGames/animal_sounds/models/quiz_model.dart';

class QuizProvider with ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  QuizState _state = QuizState();
  bool _isProcessing = false;

  final List<Animal> animals = [
    Animal(
      name: 'Dog',
      soundPath: 'sounds/dog_barks.mp3',
      options: ['Dog', 'Cat', 'Cow', 'Bird'],
    ),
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

    _state = _state.copyWith(
      selectedAnswer: answer,
      showFeedback: true,
      isCorrect: isCorrect,
      score: isCorrect ? _state.score + 10 : _state.score,
    );
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));
    await _nextQuestion();

    _isProcessing = false;
    notifyListeners();
  }

  Future<void> _nextQuestion() async {
    if (_state.currentQuestionIndex < animals.length - 1) {
      _state = _state.copyWith(
        currentQuestionIndex: _state.currentQuestionIndex + 1,
        selectedAnswer: null,
        showFeedback: false,
      );
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 300));
      await playCurrentSound();
    } else {
      _state = _state.copyWith(selectedAnswer: null, showFeedback: false);
      notifyListeners();
    }
  }

  void resetQuiz() {
    _state = QuizState();
    _isProcessing = false;
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) => playCurrentSound());
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
