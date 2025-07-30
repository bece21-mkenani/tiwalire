import 'package:flutter/material.dart';


class GreetingWidget extends StatelessWidget {
  final String name;

  const GreetingWidget({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Hello, $name!',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4.0,),
        const Text('Ready to learn something new today?',textAlign: TextAlign.center,
         style: TextStyle(
          fontSize: 16.0,
        ),),
      ],
    );
  }
}