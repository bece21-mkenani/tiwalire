import 'package:hive_flutter/adapters.dart';
import 'package:tiwalire/back_end/adapters/app_data_adapter.dart';
import 'package:tiwalire/back_end/adapters/user_adapter.dart';
import 'package:tiwalire/back_end/models/app_model.dart';
import 'package:tiwalire/back_end/models/user_model.dart';

class HiveStorage {
  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(UserAdapter());
    Hive.registerAdapter(AppDataAdapter());

    // Open boxes
    await Hive.openBox<User>('users');
    await Hive.openBox<AppData>('appData');
  }

  static Box<User> get usersBox => Hive.box<User>('users');
  static Box<AppData> get appDataBox => Hive.box<AppData>('appData');
  
}
