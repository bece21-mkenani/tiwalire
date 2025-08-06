import 'package:flutter/material.dart';

class Game {
  final String id;
  final String title;
  final String description;
  final String iconPath;
  final String category;
  final Color color;
  final int difficulty;
  final VoidCallback onTap;

  Game({
    required this.id,
    required this.title,
    required this.description,
    required this.iconPath,
    required this.category,
    required this.color,
    this.difficulty = 1,
     required this.onTap,
  });
}