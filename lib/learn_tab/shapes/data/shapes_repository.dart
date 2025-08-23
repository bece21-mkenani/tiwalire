import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:tiwalire/learn_tab/shapes/models/shape_model.dart';

class ShapeProvider extends ChangeNotifier {

  final String userId;

final List<ShapeModel> _shapes = [
      ShapeModel(
        name: 'Circle',
        svgPath: 'M50,0 A50,50 0 1,1 50,100 A50,50 0 1,1 50,0 Z',
        color: Colors.red,
      ),
      ShapeModel(
        name: 'Square',
        svgPath: 'M0,0 L100,0 L100,100 L0,100 Z',
        color: Colors.blue,
      ),
      ShapeModel(
        name: 'Triangle',
        svgPath: 'M50,0 L100,100 L0,100 Z',
        color: Colors.green,
      ),
      ShapeModel(
        name: 'Star',
        svgPath: 'M50,0 L61,35 L100,35 L69,57 L81,100 L50,75 L19,100 L31,57 L0,35 L39,35 Z',
        color: Colors.yellow,
      ),
      ShapeModel(
        name: 'Heart',
        svgPath: 'M50,15 C60,0 85,5 85,30 C85,45 70,60 50,75 C30,60 15,45 15,30 C15,5 40,0 50,15 Z',
        color: Colors.pink,
      ),
      ShapeModel(
        name: 'Diamond',
        svgPath: 'M50,0 L100,50 L50,100 L0,50 Z',
        color: Colors.purple,
      ),
      ShapeModel(
        name: 'Hexagon',
        svgPath: 'M25,0 L75,0 L100,50 L75,100 L25,100 L0,50 Z',
        color: Colors.teal,
      ),
  ];


  late int _currentIndex;
  final Box _progressBox = Hive.box('progressBox');

  final String _progressKey = 'shapes';

 
  ShapeProvider({required this.userId}) {
   
    final Map<dynamic, dynamic> userProgress = _progressBox.get(userId, defaultValue: {});
    _currentIndex = userProgress[_progressKey] ?? 0;
  }


  ShapeModel get currentShape => _shapes[_currentIndex];
  int get currentIndex => _currentIndex;
  int get totalShapes => _shapes.length;
  bool get isLastShape => _currentIndex == _shapes.length - 1;


  void _saveProgress() {
    final Map<dynamic, dynamic> userProgress = _progressBox.get(userId, defaultValue: {});
    userProgress[_progressKey] = _currentIndex;
    _progressBox.put(userId, userProgress);
  }


  void nextShape() {
    if (_currentIndex < _shapes.length - 1) {
      _currentIndex++;
      _saveProgress();
      notifyListeners();
    }
  }

  void previousShape() {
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
