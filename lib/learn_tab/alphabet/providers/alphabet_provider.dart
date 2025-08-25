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
      soundAsset: 'sounds/a.ogg',
    ),
    AlphabetModel(
      letter: 'B',
      word: 'Ball',
      imageAsset: AppImages.ball,
      soundAsset: 'sounds/b.ogg',
    ),
    AlphabetModel(
      letter: 'C',
      word: 'Cat',
      imageAsset: AppImages.cat,
      soundAsset: 'sounds/c.ogg',
    ),
    AlphabetModel(
      letter: 'D',
      word: 'Dog',
      imageAsset: AppImages.dog,
      soundAsset: 'sounds/d.ogg',
    ),
    AlphabetModel(
      letter: 'E',
      word: 'Elephant',
      imageAsset: AppImages.elephant,
      soundAsset: 'sounds/e.ogg',
    ),
    AlphabetModel(
      letter: 'F',
      word: 'Fish',
      imageAsset: AppImages.fish,
      soundAsset: 'sounds/f.ogg',
    ),
    AlphabetModel(
      letter: 'G',
      word: 'Goat',
      imageAsset: AppImages.goat,
      soundAsset: 'sounds/g.ogg',
    ),
    AlphabetModel(
      letter: 'H',
      word: 'House',
      imageAsset: AppImages.house,
      soundAsset: 'sounds/h.ogg',
    ),
    AlphabetModel(
      letter: 'I',
      word: 'Ice Cream',
      imageAsset: AppImages.iceCream,
      soundAsset: 'sounds/i.ogg',
    ),
    AlphabetModel(
      letter: 'J',
      word: 'Jar',
      imageAsset: AppImages.jar,
      soundAsset: 'sounds/j.ogg',
    ),
    AlphabetModel(
      letter: 'K',
      word: 'Kite',
      imageAsset: AppImages.kite,
      soundAsset: 'sounds/k.ogg',
    ),
    AlphabetModel(
      letter: 'L',
      word: 'Lion',
      imageAsset: AppImages.lion,
      soundAsset: 'sounds/l.ogg',
    ),
    AlphabetModel(
      letter: 'M',
      word: 'Moon',
      imageAsset: AppImages.moon,
      soundAsset: 'sounds/m.ogg',
    ),
    AlphabetModel(
      letter: 'N',
      word: 'Nest',
      imageAsset: AppImages.nest,
      soundAsset: 'sounds/n.ogg',
    ),
    AlphabetModel(
      letter: 'O',
      word: 'Orange',
      imageAsset: AppImages.orange,
      soundAsset: 'sounds/o.ogg',
    ),
    AlphabetModel(
      letter: 'P',
      word: 'Pencils',
      imageAsset: AppImages.eight,
      soundAsset: 'sounds/p.ogg',
    ),
    AlphabetModel(
      letter: 'Q',
      word: 'Queen',
      imageAsset: AppImages.queen,
      soundAsset: 'sounds/q.ogg',
    ),
    AlphabetModel(
      letter: 'R',
      word: 'Rabbit',
      imageAsset: AppImages.rabbit,
      soundAsset: 'sounds/r.ogg',
    ),
    AlphabetModel(
      letter: 'S',
      word: 'Sun',
      imageAsset: AppImages.sun,
      soundAsset: 'sounds/s.ogg',
    ),
    AlphabetModel(
      letter: 'T',
      word: 'Train',
      imageAsset: AppImages.train,
      soundAsset: 'sounds/t.ogg',
    ),
    AlphabetModel(
      letter: 'U',
      word: 'Umbrella',
      imageAsset: AppImages.umbrella,
      soundAsset: 'sounds/u.ogg',
    ),
    AlphabetModel(
      letter: 'V',
      word: 'Van',
      imageAsset: AppImages.van,
      soundAsset: 'sounds/v.ogg',
    ),
    AlphabetModel(
      letter: 'W',
      word: 'Watermelon',
      imageAsset: AppImages.watermelon,
      soundAsset: 'sounds/w.ogg',
    ),
    AlphabetModel(
      letter: 'X',
      word: 'Xylophone',
      imageAsset: AppImages.xylophone,
      soundAsset: 'sounds/x.ogg',
    ),
    AlphabetModel(
      letter: 'Y',
      word: 'Yo-yo',
      imageAsset: AppImages.yoyo,
      soundAsset: 'sounds/y.ogg',
    ),
    AlphabetModel(
      letter: 'Z',
      word: 'Zebra',
      imageAsset: AppImages.zebra,
      soundAsset: 'sounds/z.ogg',
    ),
  ];

  late int _currentIndex;
  final Box _progressBox = Hive.box('progressBox');

  final String _progressKey = 'alphabet';

  AlphabetProvider({required this.userId}) {
    final Map<dynamic, dynamic> userProgress = _progressBox.get(
      userId,
      defaultValue: {},
    );
    _currentIndex = userProgress[_progressKey] ?? 0;
  }

  List<AlphabetModel> get alphabets => _alphabets;
  int get currentIndex => _currentIndex;
  AlphabetModel get currentAlphabet => _alphabets[_currentIndex];
  int get totalAlphabets => _alphabets.length;
  bool get isLastLetter => _currentIndex == _alphabets.length - 1;

  void _saveProgress() {
    final Map<dynamic, dynamic> userProgress = _progressBox.get(
      userId,
      defaultValue: {},
    );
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
