import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:tiwalire/learn_tab/alphabet/models/alphabet_model.dart';
import 'package:tiwalire/constants/app_images.dart';

class AlphabetProvider extends ChangeNotifier {

  final String userId;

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
 
  ];

  late int _currentIndex;
  final Box _progressBox = Hive.box('progressBox');
 
  final String _progressKey = 'alphabet';

 
  AlphabetProvider({required this.userId}) {
  
    final Map<dynamic, dynamic> userProgress = _progressBox.get(userId, defaultValue: {});
    _currentIndex = userProgress[_progressKey] ?? 0;
  }


  List<AlphabetModel> get alphabets => _alphabets;
  int get currentIndex => _currentIndex;
  AlphabetModel get currentAlphabet => _alphabets[_currentIndex];
  int get totalAlphabets => _alphabets.length;
  bool get isLastLetter => _currentIndex == _alphabets.length - 1;

  void _saveProgress() {
    final Map<dynamic, dynamic> userProgress = _progressBox.get(userId, defaultValue: {});
    userProgress[_progressKey] = _currentIndex;
    _progressBox.put(userId, userProgress);
  }

  
  void nextLetter() {
    if (_currentIndex < _alphabets.length - 1) {
      _currentIndex++;
      _saveProgress();
      notifyListeners();
    }
  }

  void previousLetter() {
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