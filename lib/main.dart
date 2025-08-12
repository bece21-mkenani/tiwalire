import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/learn_tab/alphabet/providers/alphabet_provider.dart';
import 'package:tiwalire/learn_tab/numbers/providers/number_provider.dart';
import 'package:tiwalire/play_tab/animal_sounds/providers/quiz_provider.dart';
import 'package:tiwalire/feature_setting/providers/settings_provider.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/feature_home/screens/main_screen.dart';
import 'package:tiwalire/play_tab/ballonPop/providers/balloon_provider.dart';
import 'package:tiwalire/play_tab/shape_sorter/provider/shape_provider.dart';

void main() {
  runApp(
    ImosysAppWrapper(
      config: ImosysConfig(
        defaultFontSize: 16.0, // Default text size
        defaultFontColor: Colors.black, // Default text color
        primaryColor: Colors.blue, // Primary theme color
        defaultHorizontalPadding: 12.0,
        defaultVerticalPadding: 8.0,
        defaultHorizontalMargin: 20.0,
        defaultVerticalMargin: 16.0,
        defaultContainerRadius: 16.0,
        primaryButtonBackgroundColor:
            Colors.orange, // Primary button background color
        primaryButtonTextColor: Colors.white, // Primary button text color
      ),
      child: MyApp(), // The root app widget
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
        ChangeNotifierProvider(create: (context) =>  AlphabetProvider()),
        ChangeNotifierProvider(create: (context) =>    NumberProvider()),
      
        
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Tiwalire App',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const MainWrapper(),
      ),
    );
  }
}
