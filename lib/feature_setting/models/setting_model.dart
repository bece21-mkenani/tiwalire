import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

@HiveType(typeId: 1)
class UserModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  final String avatarPath; 

  @HiveField(3)
  final int age;

  @HiveField(4)
  final String grade;

  UserModel({
    required this.id,
    required this.name,
    required this.avatarPath,
    required this.age,
    required this.grade,
  });

  factory UserModel.create({
    required String name,
    required int age,
    required String grade,
    required String avatarPath,
  }) {
    return UserModel(
      id: const Uuid().v4(),
      name: name,
      avatarPath: avatarPath,
      age: age,
      grade: grade,
    );
  }
}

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
