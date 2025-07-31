import 'package:flutter/material.dart';

class LearningCategory {
  final String id;
  final String title;
  final String description;
  final String iconPath;
  final double progress;
  final Color color;
  final Color lightColor;

  LearningCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.iconPath,
    required this.progress,
    required this.color,
    required this.lightColor,
  });
}
