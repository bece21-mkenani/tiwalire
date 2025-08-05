import 'package:flutter/material.dart';

class SettingItem {
  final String title;
  final IconData icon;
  final Function() onTap;
  final Color color;

  SettingItem({
    required this.title,
    required this.icon,
    required this.onTap,
    required this.color,
  });
}

class Profile {
  final String name;
  final String avatarPath;
  final int age;
  final String grade;

  Profile({
    required this.name,
    required this.avatarPath,
    required this.age,
    required this.grade,
  });
}