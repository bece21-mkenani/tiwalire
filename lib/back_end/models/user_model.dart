
import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class User {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String? profilePicturePath;
  
  User({
    required this.id,
    required this.name,
    this.profilePicturePath,
  });
}
