import 'package:flutter/material.dart';
import 'package:tiwalire/feature_play/models/game_model.dart';
import 'package:tiwalire/feature_play/widgets/game_card.dart';
import 'package:tiwalire/playGames/animal_sounds/screens/quiz_screen.dart';
import 'package:tiwalire/playGames/ballonPop/screens/balloon_screen.dart';
import 'package:tiwalire/playGames/latterMatch/screens/alphabet_screen.dart';
import 'package:tiwalire/playGames/shape_sorter/screens/shape_screen.dart';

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

          // controlling the tap action for each game
          onTap: () {
            if (game.id == 'animal_sounds') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => QuizScreen()),
              );
            } else if (game.id == 'match_letter') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AlphabetScreen()),
              );
            } else if (game.id == 'balloon_pop') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => BalloonScreen()),
              );
            }else if (game.id == 'shape_sorter') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ShapeSorterScreen()),
              );
            }

            // Add more routes for other games as needed
          },
        );
      },
    );
  }
}
