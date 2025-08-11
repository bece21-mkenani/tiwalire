// models.dart
import 'package:flutter/material.dart';

enum ShapeType { circle, square, triangle, star, heart, diamond }

class ShapeData {
  final ShapeType shape;
  final Color color;
  
  ShapeData({required this.shape, required this.color});
}