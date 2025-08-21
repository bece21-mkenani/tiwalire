import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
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

 late int _currentIndex;
  final Box _progressBox = Hive.box('progressBox');
  final String _progressKey = 'numbers_progress';

  NumberProvider() {
    _currentIndex = _progressBox.get(_progressKey, defaultValue: 0);
  }

  NumberModel get currentNumber => _numbers[_currentIndex];
  int get currentIndex => _currentIndex;
  int get totalNumbers => _numbers.length;

  bool get isLastNumber => _currentIndex == _numbers.length - 1;
  
  void nextNumber() {
    if (_currentIndex < _numbers.length - 1) {
      _currentIndex++;
      _progressBox.put(_progressKey, _currentIndex);
      notifyListeners();
    }
  }

  void previousNumber() {
    if (_currentIndex > 0) {
      _currentIndex--;
      _progressBox.put(_progressKey, _currentIndex);
      notifyListeners();
    }
  }
  // restting progree 
    void resetProgress() {
    _currentIndex = 0;
    _progressBox.put(_progressKey, 0); 
    notifyListeners();
  }
}
