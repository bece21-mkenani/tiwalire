import 'package:hive/hive.dart';

class UserProfile {
  static Box get _box => Hive.box('user_profile_box');
  static String get name => _box.get('child_name', defaultValue: 'Friend');
  static Future<void> saveName(String name) async {
    await _box.put('child_name', name.trim());
  }
}
