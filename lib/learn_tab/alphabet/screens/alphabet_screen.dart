// features/alphabet/screens/alphabet_screen.dart
// Main screen for learning alphabet letters

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/learn_tab/alphabet/providers/alphabet_provider.dart';
import 'package:tiwalire/learn_tab/alphabet/widgets/alphabet_card.dart';
import 'package:tiwalire/learn_tab/alphabet/widgets/alphabet_tracing_canvas.dart';
import 'package:tiwalire/learn_tab/numbers/screens/number_screen.dart';
import 'package:tiwalire/utilities/app_tills.dart';

class AlphabetScreen extends StatelessWidget {
  const AlphabetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alphabetProvider = Provider.of<AlphabetProvider>(context);
    final current = alphabetProvider.currentAlphabet;
    final player = AudioPlayer();

    // Key to control tracing canvas
    final GlobalKey<AlphabetTracingCanvasState> tracingKey =
        GlobalKey<AlphabetTracingCanvasState>();

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: ImosysTextWidget(
          text: "Alphabet Learning",
          size: 24,
          color: AppColors.white,
        ),
        backgroundColor: Colors.orange[800],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Expanded(
            flex: 3,
            child: AlphabetCard(
              alphabet: current,
              onTapSound: () {
                player.play(AssetSource(current.soundAsset));
              },
            ),
          ),
          Expanded(
            flex: 2,
            child: AlphabetTracingCanvas(
              key: tracingKey,
              letter: current.letter,
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: alphabetProvider.isLastLetter
                ? SizedBox(
                    width: double.infinity,
                    child: FloatingActionButton(
                      backgroundColor: AppColors.tertiary,
                      foregroundColor: AppColors.white,
                      onPressed: () {
                        AppUtils.completeGame(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => NumberScreen()),
                        );
                      },
                      child: ImosysTextWidget(
                        text: 'Complete',
                        size: 18,
                        color: AppColors.white,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, size: 40),
                        onPressed: alphabetProvider.previousLetter,
                        color: Colors.orange[800],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          tracingKey.currentState?.clearDrawing();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text("Clear"),
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward, size: 40),
                        onPressed: alphabetProvider.nextLetter,
                        color: Colors.orange[800],
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
