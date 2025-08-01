import 'package:flutter/material.dart';
import 'package:tiwalire/feature_play/models/game_model.dart';
import 'package:tiwalire/feature_play/widgets/game_card.dart';

class GameGrid extends StatelessWidget {
  final List<Game> games;

  const GameGrid({super.key, required this.games});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount:2,
        childAspectRatio: 1/1.4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: games.length,
      itemBuilder: (context, index) {
        final game = games[index];
        return GameCard(game: game);
      },
    );
  }
}