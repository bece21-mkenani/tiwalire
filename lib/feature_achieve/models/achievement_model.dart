import 'package:flutter/material.dart';

class Achievement {
  final String id;
  final String title;
  final String description;
  final String iconPath;
  final int pointsRequired;
  final bool unlocked;
  final DateTime? unlockedDate;
  final Color color;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconPath,
    required this.pointsRequired,
    this.unlocked = false,
    this.unlockedDate,
    required this.color,
  });
}