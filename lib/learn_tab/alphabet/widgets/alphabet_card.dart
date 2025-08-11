// features/alphabet/widgets/alphabet_card.dart
// Displays a single letter card with image and word

import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/learn_tab/alphabet/models/alphabet_model.dart';

class AlphabetCard extends StatelessWidget {
  final AlphabetModel alphabet;
  final VoidCallback onTapSound;

  const AlphabetCard({
    super.key,
    required this.alphabet,
    required this.onTapSound,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              ImosysTextWidget(
                text: alphabet.letter,
                size: 80,
                fontWeight: FontWeight.bold,
                color: Colors.orange[800],
              ),
              SizedBox(
                width: 100, // fixed width
                height: 100, // fixed height
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8), // smooth corners
                  child: Image.asset(
                    alphabet.imageAsset,
                    fit: BoxFit.cover, // makes it fill nicely
                  ),
                ),
              ),
              SizedBox(height: 10,),
              ImosysTextWidget(text: alphabet.word, size: 32),
              SizedBox(height: 10,),
              IconButton(
                icon: const Icon(Icons.volume_up, size: 40, color: Colors.blue),
                onPressed: onTapSound,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
