import 'package:flutter/material.dart';
import 'package:tiwalire/playGames/animal_sounds/screens/quiz_screen.dart';
import 'package:tiwalire/feature_play/models/game_model.dart';
import 'package:tiwalire/feature_play/widgets/game_card.dart';
// Import your game screens below

class GameGrid extends StatelessWidget {
  final List<Game> games;

  const GameGrid({super.key, required this.games});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: games.length,
      itemBuilder: (context, index) {
        final game = games[index];
        return GameCard(
          game: game,
          onTap: () {
            if (game.id == 'animal_sounds') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => QuizScreen()),
              );
            // } else if (game.id == 'memory_cards') {
            //   Navigator.push(
            //     context,
            //     MaterialPageRoute(builder: (_) => MemoryCardsScreen()),
            //   );
            }
            // Add more routes for other games as needed
          },
        );
      },
    );
  }
}
