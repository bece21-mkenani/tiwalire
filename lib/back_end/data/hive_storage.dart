import 'package:hive_flutter/adapters.dart';
import 'package:tiwalire/back_end/adapters/app_data_adapter.dart';
import 'package:tiwalire/back_end/models/app_model.dart';


class HiveStorage {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(AppDataAdapter());
    await Hive.openBox<AppData>('appData');
  }
  static Box<AppData> get appDataBox => Hive.box<AppData>('appData');
}
