import 'package:hive/hive.dart';

@HiveType(typeId: 1)
class AppData {
  @HiveField(0)
  String? currentUserId;
  
  @HiveField(1)
  int dailyTarget = 6; // Default target
  
  @HiveField(2)
  int completedToday = 0; // Starts at 0
  
  @HiveField(3)
  double progress = 0.0; // 0-1 range
}