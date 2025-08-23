import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
class AppDataProvider with ChangeNotifier {
  final String userId;
  final Box _progressBox = Hive.box('progressBox');
  
  final int dailyTarget = 3;

  AppDataProvider({required this.userId}) {
    checkAndResetDailyProgress();
  }

  Map<dynamic, dynamic> _getUserProgressMap() {
    return _progressBox.get(userId, defaultValue: {}) as Map;
  }

  void _saveProgress(Map<dynamic, dynamic> userProgress) {
    _progressBox.put(userId, userProgress);
    notifyListeners();
  }

  String get progressPercentage {
    final userProgress = _getUserProgressMap();
    final completed = userProgress['completedToday'] ?? 0;
    final progress = (completed / dailyTarget).clamp(0.0, 1.0);
    return '${(progress * 100).toStringAsFixed(0)}%';
  }
  
  String get dailyTargetText {
    final userProgress = _getUserProgressMap();
    final completed = userProgress['completedToday'] ?? 0;
    return '$completed/$dailyTarget';
  }

  double get progress {
    final userProgress = _getUserProgressMap();
    final completed = userProgress['completedToday'] ?? 0;
    return (completed / dailyTarget).clamp(0.0, 1.0);
  }

  Future<void> incrementDailyCompleted() async {
    final userProgress = _getUserProgressMap();
    var completed = userProgress['completedToday'] ?? 0;
    if (completed >= dailyTarget) {
      return;
    }
    completed += 1;
    userProgress['completedToday'] = completed;
    
    _saveProgress(userProgress);
  }

  Future<void> resetDailyProgress() async {
    final userProgress = _getUserProgressMap();
    userProgress['completedToday'] = 0;
    _saveProgress(userProgress);
  }

  Future<void> checkAndResetDailyProgress() async {
    final userProgress = _getUserProgressMap();
    final lastResetTimestamp = userProgress['lastResetTimestamp'] as int?;
    final today = DateTime.now();
    final lastResetDate = lastResetTimestamp != null
        ? DateTime.fromMillisecondsSinceEpoch(lastResetTimestamp)
        : null;
    if (lastResetDate == null || lastResetDate.day != today.day) {
      await resetDailyProgress();
      userProgress['lastResetTimestamp'] = today.millisecondsSinceEpoch;
      _saveProgress(userProgress);
    }
  }
}