import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ProgressManager {
  static const List<String> _progressKeys = [
    'alphabet_progress',
    'numbers_progress',
    'shapes_progress',
  ];

  static void resetAllProgress(BuildContext context) {
    final box = Hive.box('progressBox');

    for (final key in _progressKeys) {
      box.put(key, 0);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All progress has been reset!'),
        backgroundColor: Colors.green,
      ),
    );
  }
}