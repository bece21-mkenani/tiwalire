import 'package:flutter/material.dart';
import 'package:tiwalire/back_end/data/hive_storage.dart';
import 'package:tiwalire/back_end/models/app_model.dart';
import 'package:tiwalire/back_end/models/user_model.dart';

class AppDataProvider with ChangeNotifier {
  User? _currentUser;
  AppData _appData = AppData();
  bool _isSoundOff = false; 

  AppDataProvider() {
    _loadData();
  }

  User? get currentUser => _currentUser;
  AppData get appData => _appData;

  String get progressPercentage =>
      '${(_appData.progress * 100).toStringAsFixed(0)}%';
  String get dailyTargetText =>
      '${_appData.completedToday}/${_appData.dailyTarget}';
  double get progress => _appData.progress;
  // Add this getter to your provider
  bool get isDailyTargetReached =>
      _appData.completedToday >= _appData.dailyTarget;
    // GETTER for the boolean
  bool get  isSoundOff =>  _isSoundOff ;

  Future<void> _loadData() async {
    final appDataBox = HiveStorage.appDataBox;
    final usersBox = HiveStorage.usersBox;

    // Load app data
    if (appDataBox.isNotEmpty) {
      _appData = appDataBox.getAt(0) ?? AppData();
    } else {
      await appDataBox.add(_appData);
    }
    // calling the auto reset method
    await checkAndResetDailyProgress();
    // Load current user if exists
    if (_appData.currentUserId != null) {
      _currentUser = usersBox.get(_appData.currentUserId!);
    }

    notifyListeners();
  }

  Future<void> loginUser(String userId) async {
    final usersBox = HiveStorage.usersBox;
    final appDataBox = HiveStorage.appDataBox;

    _currentUser = usersBox.get(userId);
    _appData.currentUserId = userId;

    await appDataBox.putAt(0, _appData);
    notifyListeners();
  }

  Future<void> addUserProfile(User user) async {
    final usersBox = HiveStorage.usersBox;
    await usersBox.put(user.id, user);

    // If this is the first user, set as current
    if (_currentUser == null) {
      await loginUser(user.id);
    }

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
      return; // Stop here if target already reached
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

  Future<void> setDailyTarget(int target) async {
    final appDataBox = HiveStorage.appDataBox;
    _appData.dailyTarget = target;
    await appDataBox.putAt(0, _appData);
    notifyListeners();
  }

  // handling picture
  Future<void> updateProfilePicture(String userId, String imagePath) async {
    final usersBox = HiveStorage.usersBox;
    final user = usersBox.get(userId);
    if (user != null) {
      user.profilePicturePath = imagePath;
      await usersBox.put(userId, user);

      if (userId == _appData.currentUserId) {
        _currentUser = user;
      }

      notifyListeners();
    }
  }

  // hard reset progress
  Future<void> resetDailyProgress() async {
    final appDataBox = HiveStorage.appDataBox;
    // Reset to initial state
    _appData.completedToday = 0;
    _appData.progress = 0.0;

    await appDataBox.putAt(0, _appData);
    notifyListeners();
  }

  // auto reset on a new data
  Future<void> checkAndResetDailyProgress() async {
    final appDataBox = HiveStorage.appDataBox;
    final today = DateTime.now();

    // Check if we need to reset (new day)
    if (_appData.lastResetDate == null ||
        _appData.lastResetDate!.day != today.day) {
      await resetDailyProgress();
      _appData.lastResetDate = today;
      await appDataBox.putAt(0, _appData);
    }
  }

  // variable for toggling sound
  Future<void>  toggleIsSoundOff () async {
    _isSoundOff = ! _isSoundOff ;
    notifyListeners();
  }
}
