import 'package:tiwalire/feature_play/models/game_model.dart';
import 'package:tiwalire/constants/app_colors.dart';

class GameData {
  static List<Game> allGames = [
    Game(
      id: 'match_letter',
      title: 'Match-Letter',
      description: 'Connect uppercase and lowercase letters',
      iconPath: 'assets/images/letters.jpg',
      category: 'Alphabet',
      color: AppColors.alphabet,
    ),
    Game(
      id: 'balloon_pop',
      title: 'Balloon-Pop',
      description: 'Pop balloons with the correct numbers',
      iconPath: 'assets/images/ballons.jpg',
      category: 'Numbers',
      color: AppColors.numbers,
    ),
    Game(
      id: 'shape_sorter',
      title: 'Shape-Sorter',
      description: 'Match shapes to their correct holes',
      iconPath: 'assets/images/shapes.png',
      category: 'Shapes',
      color: AppColors.shapes,
    ),
    Game(
      id: 'animal_sounds',
      title: 'Animal Sound Quiz',
      description: 'Guess animals by their sounds',
      iconPath: 'assets/images/animals.jpg',
      category: 'Animals',
      color: AppColors.animals,
    ),
    Game(
      id: 'memory_cards',
      title: 'Memory Cards',
      description: 'Find matching pairs of cards',
      iconPath: 'assets/images/memory.jpg',
      category: 'Memory',
      color: AppColors.dailyLife,
    ),
    Game(
      id: 'simple_puzzles',
      title: 'Simple Puzzles',
      description: 'Complete pictures by arranging pieces',
      iconPath: 'assets/images/puzzle.png',
      category: 'Puzzles',
      color: AppColors.primary,
    ),
  ];

  static List<Game> gamesByCategory(String category) {
    return allGames.where((game) => game.category == category).toList();
  }
}
