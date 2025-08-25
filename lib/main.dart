import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/adapters/user_model_adapter.dart';
import 'package:tiwalire/back_end/providers/achive_provider.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/feature_home/screens/splash_screen.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';
import 'package:tiwalire/feature_setting/providers/settings_provider.dart';
import 'package:tiwalire/play_tab/animal_sounds/providers/quiz_provider.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/play_tab/ballonPop/providers/balloon_provider.dart';
import 'package:tiwalire/play_tab/shape_sorter/provider/shape_provider.dart';
                     
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Hive.initFlutter();
  Hive.registerAdapter(UserModelAdapter());
  await Hive.openBox<UserModel>('users');
  await Hive.openBox<String>('userSession');
  await Hive.openBox('progressBox');
  await Hive.openBox('achievements');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return ImosysAppWrapper(
      config: ImosysConfig(
        defaultFontSize: 16.0,
        defaultFontColor: Colors.black,
        primaryColor: Colors.blue,
        defaultHorizontalPadding: 12.0,
        defaultVerticalPadding: 8.0,
        defaultHorizontalMargin: 16.0,
        defaultVerticalMargin: 20.0,
        defaultContainerRadius: 16.0,
        primaryButtonTextColor: Colors.white,
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Tiwalire App',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: SplashScreen(),

        builder: (context, child) {
          return MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (context) => UserProvider()),
              ChangeNotifierProvider(
                create: (context) => AchievementProvider(),
              ),
              ChangeNotifierProvider(create: (context) => SettingsProvider()),
              ChangeNotifierProvider(create: (context) => QuizProvider()),
              ChangeNotifierProvider(create: (context) => BalloonProvider()),
              ChangeNotifierProvider(
                create: (context) => ShapeSorterProvider(),
              ),
              ChangeNotifierProxyProvider<UserProvider, AppDataProvider>(
                create: (context) => AppDataProvider(userId: null),
                update: (context, userProvider, previousAppDataProvider) {
                  final activeUserId = userProvider.activeUser?.id;
                  return AppDataProvider(userId: activeUserId);
                },
              ),
            ],
            child: child!,
          );
        },
      ),
    );
  }
}
