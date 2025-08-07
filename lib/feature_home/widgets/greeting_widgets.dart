import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/constants/strings.dart';

class GreetingWidget extends StatelessWidget {
  final String name;

  const GreetingWidget({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ImosysTextWidget(
          text: 'Say hie to, $name!',
          align: TextAlign.center,
          color: Colors.green,
          style: GoogleFonts.openSans(
            textStyle: const TextStyle(
              fontSize: 24,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 10),
        ImosysTextWidget(
          text: Strings.readyToLearn,
          align: TextAlign.center,
          style: GoogleFonts.playfairDisplay(
            textStyle: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
        ),
      ],
    );
  }
}
