import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class AppDataProvider with ChangeNotifier {
  final String? userId;
  final Box _progressBox = Hive.box('progressBox');
  final int dailyTarget = 3;

  AppDataProvider({required this.userId}) {
    if (userId != null) {
      checkAndResetDailyProgress();
    }
  }
  Map<dynamic, dynamic> _getUserProgressMap() {
    if (userId == null) return {};
    return _progressBox.get(userId!, defaultValue: {}) as Map;
  }

  void _saveProgress(Map<dynamic, dynamic> userProgress) {
    if (userId == null) return;
    _progressBox.put(userId!, userProgress);
    notifyListeners();
  }

  bool get isDailyTargetReached {
    final userProgress = _getUserProgressMap();
    final completed = userProgress['completedToday'] ?? 0;
    return completed >= dailyTarget;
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
    if (userId == null) return;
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
    if (userId == null) return;
    final userProgress = _getUserProgressMap();
    userProgress['completedToday'] = 0;
    _saveProgress(userProgress);
  }

  Future<void> checkAndResetDailyProgress() async {
    if (userId == null) return;
    final userProgress = _getUserProgressMap();
    final lastResetTimestamp = userProgress['lastResetTimestamp'] as int?;

    final today = DateTime.now();

    final lastResetDate = lastResetTimestamp != null
        ? DateTime.fromMillisecondsSinceEpoch(lastResetTimestamp)
        : null;

    if (lastResetDate == null ||
        lastResetDate.year != today.year ||
        lastResetDate.month != today.month ||
        lastResetDate.day != today.day) {
      await resetDailyProgress();
      userProgress['lastResetTimestamp'] = today.millisecondsSinceEpoch;
      _saveProgress(userProgress);
    }
  }
}
