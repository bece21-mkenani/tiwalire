import 'package:flutter/material.dart';
import 'package:tiwalire/constants/app_images.dart';
import '../models/number_model.dart';

// State management for numbers learning
class NumberProvider extends ChangeNotifier {
  final List<NumberModel> _numbers = [
    NumberModel(
      number: "1",
      name: "One",
      imageAsset: AppImages.one,
      soundAsset:"sounds/one_fish.mp3",
    ),
    NumberModel(
      number: "2",
      name: "Two",
      imageAsset: AppImages.two,
      soundAsset: "sounds/two_cards.mp3",
    ),
    // Add more numbers here...
  ];

  int _currentIndex = 0;
  final Set<String> _learnedNumbers = {};

  NumberModel get currentNumber => _numbers[_currentIndex];

  double get progress => _learnedNumbers.length / _numbers.length;

  void markNumberAsLearned() {
    _learnedNumbers.add(currentNumber.number);
    notifyListeners();
  }

  void nextNumber() {
    if (_currentIndex < _numbers.length - 1) {
      _currentIndex++;
      notifyListeners();
    }
  }

  void previousNumber() {
    if (_currentIndex > 0) {
      _currentIndex--;
      notifyListeners();
    }
  }
}
