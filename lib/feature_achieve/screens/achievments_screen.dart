import 'package:flutter/material.dart';

class AchievmentsScreen extends StatelessWidget {
  const AchievmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Achievments')),
      body: const Center(child: Text('Achievments')),   
    );
  }
}