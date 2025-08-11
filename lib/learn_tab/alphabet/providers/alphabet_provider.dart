
import 'package:flutter/material.dart';
import 'package:tiwalire/learn_tab/alphabet/models/alphabet_model.dart';
import 'package:tiwalire/constants/app_images.dart';

class AlphabetProvider extends ChangeNotifier {
  // Offline alphabet dataset (all local assets)
  final List<AlphabetModel> _alphabets = [
    AlphabetModel(
      letter: 'A',
      word: 'Apple',
      imageAsset: AppImages.apple,
      soundAsset: 'alph_sound/a.mp3',
    ),
    AlphabetModel(
      letter: 'B',
      word: 'Ball',
      imageAsset: AppImages.ball,
      soundAsset: 'alph_sound/b.mp3',
    ),
    // Add all letters...
  ];

  int _currentIndex = 0;

  // A set to keep track of learned letter indices
  final Set<int> _learnedIndices = {};

  List<AlphabetModel> get alphabets => _alphabets;
  int get currentIndex => _currentIndex;

  AlphabetModel get currentAlphabet => _alphabets[_currentIndex];

  /// Marks the current letter as learned
  void markCurrentAsLearned() {
    _learnedIndices.add(_currentIndex);
    notifyListeners();
  }

  /// Returns the number of letters learned so far
  int get learnedCount => _learnedIndices.length;

  /// Returns the progress as a percentage from 0.0 to 1.0
  double get progress => _alphabets.isEmpty
      ? 0
      : _learnedIndices.length / _alphabets.length;

  void nextLetter() {
    if (_currentIndex < _alphabets.length - 1) {
      _currentIndex++;
      notifyListeners();
    }
  }

  void previousLetter() {
    if (_currentIndex > 0) {
      _currentIndex--;
      notifyListeners();
    }
  }
}
