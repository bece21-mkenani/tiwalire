import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/feature_play/models/game_model.dart';
import 'package:tiwalire/constants/app_colors.dart';

class GameData {
  static List<Game> allGames = [
    Game(
      id: 'match_letter',
      title: 'Match-Letter',
      description: 'Connect uppercase and lowercase letters',
      iconPath: AppImages.letterImage,
      category: 'Alphabet',
      color: AppColors.alphabet,
    ),
    Game(
      id: 'balloon_pop',
      title: 'Balloon-Pop',
      description: 'Pop balloons with the correct numbers',
      iconPath: AppImages.balloonImage,
      category: 'Numbers',
      color: AppColors.numbers,
    ),
    Game(
      id: 'shape_sorter',
      title: 'Shape-Sorter',
      description: 'Match shapes to their correct holes',
      iconPath: AppImages.shapesImage,
      category: 'Shapes',
      color: AppColors.shapes,
    ),
    Game(
      id: 'animal_sounds',
      title: 'Animal-s-Quiz',
      description: 'Guess animals by their sounds',
      iconPath: AppImages.aniImage,
      category: 'Animals',
      color: AppColors.animals,
    ),
    Game(
      id: 'memory_cards',
      title: 'Memory Cards',
      description: 'Find matching pairs of cards',
      iconPath: AppImages.memoryImage,
      category: 'Memory',
      color: AppColors.dailyLife,
    ),
    Game(
      id: 'simple_puzzles',
      title: 'Simple Puzzles',
      description: 'Complete pictures by arranging pieces',
      iconPath: AppImages.puzzleImage,
      category: 'Puzzles',
      color: AppColors.primary,
    ),
  ];

  static List<Game> gamesByCategory(String category) {
    return allGames.where((game) => game.category == category).toList();
  }
}
