import 'package:hive/hive.dart';

@HiveType(typeId: 1)
class AppData {
  @HiveField(0)
  String? currentUserId;
  // Default target
  @HiveField(1)
  int dailyTarget = 3; 
  // Starts at 0
  @HiveField(2)
  int completedToday = 0; 
  // 0-1 range
  @HiveField(3)
  double progress = 0.0; 
  // date time
  @HiveField(4) // ← Add this field
  DateTime? lastResetDate;  
}