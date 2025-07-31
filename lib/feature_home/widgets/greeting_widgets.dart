import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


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
          'Welcome, $name!',
          textAlign: TextAlign.center,
          style: GoogleFonts.openSans(
            textStyle: const TextStyle(
              fontSize: 24,
            ),
          ),
        ),
        SizedBox(height: 10,),
        Text('Ready to learn something new today?',textAlign: TextAlign.center,
         style: GoogleFonts.playfairDisplay(
            textStyle: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
        ),
      ],
    );   
  }
}