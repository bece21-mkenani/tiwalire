import 'package:flutter/material.dart';
import 'package:tiwalire/back_end/data/hive_storage.dart';
import 'package:tiwalire/back_end/models/app_model.dart';
import 'package:tiwalire/back_end/models/user_model.dart';

class AppDataProvider with ChangeNotifier {
  User? _currentUser;
  AppData _appData = AppData();
  
  AppDataProvider() {
    _loadData();
  }
  
  User? get currentUser => _currentUser;
  AppData get appData => _appData;
  
  String get progressPercentage => '${(_appData.progress * 100).toStringAsFixed(0)}%';
  String get dailyTargetText => '${_appData.completedToday}/${_appData.dailyTarget}';
  
  Future<void> _loadData() async {
    final appDataBox = HiveStorage.appDataBox;
    final usersBox = HiveStorage.usersBox;
    
    // Load app data
    if (appDataBox.isNotEmpty) {
      _appData = appDataBox.getAt(0) ?? AppData();
    } else {
      await appDataBox.add(_appData);
    }
    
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
    final appDataBox = HiveStorage.appDataBox;
    _appData.completedToday += 1;
    
    // Calculate progress (example: based on daily target)
    _appData.progress = (_appData.completedToday / _appData.dailyTarget).clamp(0.0, 1.0);
    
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
}