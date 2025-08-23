import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/learn_tab/numbers/models/number_model.dart';


class NumberProvider extends ChangeNotifier {
  // 1. ADD THIS: It holds the active user's ID.
  final String userId;

  final List<NumberModel> _numbers = [
    NumberModel(number: "1", name: "One", imageAsset: AppImages.one, soundAsset: "sounds/one.mp3"),
    NumberModel(number: "2", name: "Two", imageAsset: AppImages.two, soundAsset: "sounds/two.mp3"),
   
  ];
  
  late int _currentIndex;
  final Box _progressBox = Hive.box('progressBox');
  // 2. The key is now simpler because it's nested under a user ID.
  final String _progressKey = 'numbers';

  // 3. The constructor now requires the userId.
  NumberProvider({required this.userId}) {
    // It now reads the progress from the specific user's data map.
    final Map<dynamic, dynamic> userProgress = _progressBox.get(userId, defaultValue: {});
    _currentIndex = userProgress[_progressKey] ?? 0;
  }

  // No changes to these getters
  NumberModel get currentNumber => _numbers[_currentIndex];
  int get currentIndex => _currentIndex;
  int get totalNumbers => _numbers.length;
  bool get isLastNumber => _currentIndex == _numbers.length - 1;

  // 4. A new private method to handle saving progress for the user.
  void _saveProgress() {
    final Map<dynamic, dynamic> userProgress = _progressBox.get(userId, defaultValue: {});
    userProgress[_progressKey] = _currentIndex;
    _progressBox.put(userId, userProgress);
  }

  // 5. All methods that change the index now call _saveProgress().
  void nextNumber() {
    if (_currentIndex < _numbers.length - 1) {
      _currentIndex++;
      _saveProgress();
      notifyListeners();
    }
  }

  void previousNumber() {
    if (_currentIndex > 0) {
      _currentIndex--;
      _saveProgress();
      notifyListeners();
    }
  }

  void resetProgress() {
    _currentIndex = 0;
    _saveProgress();
    notifyListeners();
  }
}