

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class AchievementProvider with ChangeNotifier {
  final Box _achievementBox = Hive.box('achievements');
  static const String allGamesCompletedKey = 'allGamesCompleted';
  bool hasCompletedAllGames(String userId) {
    return hasUnlocked(userId, allGamesCompletedKey);
  }
  void unlockAllGames(String userId) {
    unlock(userId, allGamesCompletedKey);
  }
  bool hasUnlocked(String userId, String achievementId) {
    final Map<dynamic, dynamic> userAchievements = _achievementBox.get(userId, defaultValue: {});
    return userAchievements[achievementId] ?? false;
  }
  void unlock(String userId, String achievementId) {
    final Map<dynamic, dynamic> userAchievements = _achievementBox.get(userId, defaultValue: {});
    if (userAchievements[achievementId] != true) {
      userAchievements[achievementId] = true;
      _achievementBox.put(userId, userAchievements);
      notifyListeners();
    }
  }
}