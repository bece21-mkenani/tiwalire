import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/learn_tab/numbers/models/number_model.dart';

class NumberProvider extends ChangeNotifier {
  final String userId;

  final List<NumberModel> _numbers = [
    NumberModel(
      number: "1",
      name: "One",
      imageAsset: AppImages.one,
      soundAsset: "sounds/one.ogg",
    ),
    NumberModel(
      number: "2",
      name: "Two",
      imageAsset: AppImages.two,
      soundAsset: "sounds/two.ogg",
    ),
    NumberModel(
      number: "3",
      name: "Three",
      imageAsset: AppImages.three,
      soundAsset: "sounds/three.ogg",
    ),
    NumberModel(
      number: "4",
      name: "Four",
      imageAsset: AppImages.four,
      soundAsset: "sounds/four.ogg",
    ),
    NumberModel(
      number: "5",
      name: "Five",
      imageAsset: AppImages.five,
      soundAsset: "sounds/five.ogg",
    ),
    NumberModel(
      number: "6",
      name: "Six",
      imageAsset: AppImages.six,
      soundAsset: "sounds/six.ogg",
    ),
    NumberModel(
      number: "7",
      name: "Seven",
      imageAsset: AppImages.seven,
      soundAsset: "sounds/seven.ogg",
    ),
    NumberModel(
      number: "8",
      name: "Eight",
      imageAsset: AppImages.eight,
      soundAsset: "sounds/eight.ogg",
    ),
    NumberModel(
      number: "9",
      name: "Nine",
      imageAsset: AppImages.nine,
      soundAsset: "sounds/nine.ogg",
    ),
    NumberModel(
      number: "10",
      name: "Ten",
      imageAsset: AppImages.ten,
      soundAsset: "sounds/ten.ogg",
    ),
  ];

  late int _currentIndex;
  final Box _progressBox = Hive.box('progressBox');
  final String _progressKey = 'numbers';
  NumberProvider({required this.userId}) {
    final Map<dynamic, dynamic> userProgress = _progressBox.get(
      userId,
      defaultValue: {},
    );
    _currentIndex = userProgress[_progressKey] ?? 0;
  }
  NumberModel get currentNumber => _numbers[_currentIndex];
  int get currentIndex => _currentIndex;
  int get totalNumbers => _numbers.length;
  bool get isLastNumber => _currentIndex == _numbers.length - 1;
  void _saveProgress() {
    final Map<dynamic, dynamic> userProgress = _progressBox.get(
      userId,
      defaultValue: {},
    );
    userProgress[_progressKey] = _currentIndex;
    _progressBox.put(userId, userProgress);
  }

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
