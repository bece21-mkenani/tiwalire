import 'package:flutter/material.dart';

class ShapeModel {
  final String name;
  final String svgPath; // SVG path data for drawing
  final Color color;

  const ShapeModel({
    required this.name,
    required this.svgPath,
    required this.color,
  });

  // Helper to get color name
  String get colorName {
    Map<Color, String> colorNames = {
      Colors.red: 'Red',
      Colors.blue: 'Blue',
      Colors.green: 'Green',
      Colors.yellow: 'Yellow',
      Colors.purple: 'Purple',
      Colors.orange: 'Orange',
      Colors.brown: 'Brown',
      Colors.black: 'Black',
      Colors.pink: 'Pink',
      Colors.teal: 'Teal',
    };
    return colorNames[color] ?? 'Color';
  }
}