import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/adapters/app_data_adapter.dart';
import 'package:tiwalire/back_end/adapters/profile_adapter.dart';
import 'package:tiwalire/back_end/models/app_model.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';
import 'package:tiwalire/learn_tab/alphabet/providers/alphabet_provider.dart';
import 'package:tiwalire/learn_tab/numbers/providers/number_provider.dart';
import 'package:tiwalire/play_tab/animal_sounds/providers/quiz_provider.dart';
import 'package:tiwalire/feature_setting/providers/settings_provider.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/play_tab/ballonPop/providers/balloon_provider.dart';
import 'package:tiwalire/play_tab/shape_sorter/provider/shape_provider.dart';
import 'package:tiwalire/feature_home/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('user_profile_box');
  Hive.registerAdapter(AppDataAdapter());
  await Hive.openBox<AppData>('appData');
  Hive.registerAdapter(ProfileAdapter());
  await Hive.openBox<Profile>('profiles_box');
  await Hive.initFlutter();
  await Hive.openBox('progressBox');

  runApp(
    ImosysAppWrapper(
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
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SettingsProvider()),
        ChangeNotifierProvider(create: (context) => QuizProvider()),
        ChangeNotifierProvider(create: (context) => BalloonProvider()),
        ChangeNotifierProvider(create: (context) => ShapeSorterProvider()),
        ChangeNotifierProvider(create: (context) => AlphabetProvider()),
        ChangeNotifierProvider(create: (context) => NumberProvider()),
        ChangeNotifierProvider(create: (context) => AppDataProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Tiwalire App',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: SplashScreen(),
      ),
    );
  }
}
