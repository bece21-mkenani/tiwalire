import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';

class UserProvider extends ChangeNotifier {
  final Box<UserModel> _usersBox = Hive.box<UserModel>('users');
  final Box _sessionBox = Hive.box<String>('userSession');

  final List<String> _avatars = [
    AppImages.avatar1,
    AppImages.avatar2,
    AppImages.avatar3,
  ];

  UserProvider() {
    _initializeUser();
  }

  void _initializeUser() {
    if (_usersBox.isEmpty) {
      final guestUser = UserModel.create(
        name: 'Guest',
        age: 5,
        grade: 'Beginner',
        avatarPath: _avatars.first,
      );
      _usersBox.put(guestUser.id, guestUser);

      _sessionBox.put('activeUserId', guestUser.id);
    }
  }
  List<UserModel> get allUsers => _usersBox.values.toList();
  UserModel? get activeUser {
    final activeUserId = _sessionBox.get('activeUserId');
    if (activeUserId == null) {
      if (_usersBox.isNotEmpty) {
        return _usersBox.values.first;
      }
      return null;
    }
    return _usersBox.get(activeUserId);
  }

  void addUser({
    required String name,
    required int age,
    required String grade,
  }) {
    final randomAvatar = _avatars[Random().nextInt(_avatars.length)];
    final newUser = UserModel.create(
      name: name,
      age: age,
      grade: grade,
      avatarPath: randomAvatar,
    );
    _usersBox.put(newUser.id, newUser);
    setActiveUser(newUser);
  }

  void setActiveUser(UserModel user) {
    _sessionBox.put('activeUserId', user.id);
    notifyListeners();
  }

  void deleteUser(UserModel user) {
    if (_usersBox.length <= 1) {}

    if (activeUser?.id == user.id) {
      final otherUser = _usersBox.values.firstWhere((u) => u.id != user.id);
      setActiveUser(otherUser);
    }
    _usersBox.delete(user.key);
    notifyListeners();
  }
}
