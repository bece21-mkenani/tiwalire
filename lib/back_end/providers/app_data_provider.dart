import 'package:flutter/material.dart';
import 'package:tiwalire/back_end/data/hive_storage.dart';
import 'package:tiwalire/back_end/models/app_model.dart';

class AppDataProvider with ChangeNotifier {

  AppData _appData = AppData();
  AppDataProvider() {
    _loadData();
  }

  AppData get appData => _appData;
  String get progressPercentage =>
      '${(_appData.progress * 100).toStringAsFixed(0)}%';
  String get dailyTargetText =>
      '${_appData.completedToday}/${_appData.dailyTarget}';
  double get progress => _appData.progress;
  // getter  for daily target
  bool get isDailyTargetReached =>
      _appData.completedToday >= _appData.dailyTarget;
  // GETTER for the boolean

  Future<void> _loadData() async {
    final appDataBox = HiveStorage.appDataBox;

    // Load app data
    if (appDataBox.isNotEmpty) {
      _appData = appDataBox.getAt(0) ?? AppData();
    } else {
      await appDataBox.add(_appData);
    }
    // calling the auto reset method
    await checkAndResetDailyProgress();
    notifyListeners();
  }

  Future<void> updateProgress(double progress) async {
    final appDataBox = HiveStorage.appDataBox;
    _appData.progress = progress.clamp(0.0, 1.0);
    await appDataBox.putAt(0, _appData);
    notifyListeners();
  }

  Future<void> incrementDailyCompleted() async {
    if (_appData.completedToday >= _appData.dailyTarget) {
      return;
    }
    final appDataBox = HiveStorage.appDataBox;
    _appData.completedToday += 1;

    // Calculate progres
    _appData.progress = (_appData.completedToday / _appData.dailyTarget).clamp(
      0.0,
      1.0,
    );
    await appDataBox.putAt(0, _appData);
    notifyListeners();
  }

  Future<void> resetDailyProgress() async {
    final appDataBox = HiveStorage.appDataBox;
    // Reset to initial state
    _appData.completedToday = 0;
    _appData.progress = 0.0;

    await appDataBox.putAt(0, _appData);
    notifyListeners();
  }
  Future<void> checkAndResetDailyProgress() async {
    final appDataBox = HiveStorage.appDataBox;
    final today = DateTime.now();
    if (_appData.lastResetDate == null ||
        _appData.lastResetDate!.day != today.day) {
      await resetDailyProgress();
      _appData.lastResetDate = today;
      await appDataBox.putAt(0, _appData);
    }
  }
}
