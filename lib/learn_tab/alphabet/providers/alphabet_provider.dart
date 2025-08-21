
import 'package:flutter/material.dart';
import 'package:hive/hive.dart'; 
import 'package:tiwalire/learn_tab/alphabet/models/alphabet_model.dart';
import 'package:tiwalire/constants/app_images.dart';

class AlphabetProvider extends ChangeNotifier {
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

  // Getting the Hive box
  final Box _progressBox = Hive.box('progressBox'); 

  // Unique key for this lesson
  final String _progressKey = 'alphabet_progress'; 

  //MODIFIED CONSTRUCTOR
  AlphabetProvider() {

  // Reading the saved indiex from hive
    _currentIndex = _progressBox.get(_progressKey, defaultValue: 0);
  }

  List<AlphabetModel> get alphabets => _alphabets;
  int get currentIndex => _currentIndex;
  AlphabetModel get currentAlphabet => _alphabets[_currentIndex];
  int get totalAlphabets => _alphabets.length;

  //checking if we are on the last letter
  bool get isLastLetter => _currentIndex == _alphabets.length - 1;

  void nextLetter() {
    if (_currentIndex < _alphabets.length - 1) {
      _currentIndex++;
      _progressBox.put(_progressKey, _currentIndex); // <-- Save to Hive
      notifyListeners();
    }
  }
 // saving to hive
  void previousLetter() {
    if (_currentIndex > 0) {
      _currentIndex--;
      _progressBox.put(_progressKey, _currentIndex); 
      notifyListeners();
    }
  }
 // Resetting
  void resetProgress() {
    _currentIndex = 0;
    _progressBox.put(_progressKey, 0);
    notifyListeners();
  }
}