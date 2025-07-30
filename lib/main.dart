
import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/feature_home/screens/home_page.dart';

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
        primaryButtonBackgroundColor: Colors.orange, // Primary button background color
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
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Learn App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}                                   