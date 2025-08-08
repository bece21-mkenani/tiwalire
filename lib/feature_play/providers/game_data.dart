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
      onTap: () {       // Add your match letter game logic here
      },
    ),
    Game(
      id: 'balloon_pop',
      title: 'Balloon-Pop',
      description: 'Pop balloons with the correct numbers',
      iconPath: AppImages.balloonImage,
      category: 'Numbers',
      color: AppColors.numbers,
      onTap: () {
        // Add your balloon pop game logic here
      },
    ),
    Game(
      id: 'shape_sorter',
      title: 'Shape-Sorter',
      description: 'Match shapes to their correct holes',
      iconPath: AppImages.shapesImage,
      category: 'Shapes',
      color: AppColors.shapes,
      onTap: () {
        // Add your shape sorter game logic here
      },
    ),
    Game(
      id: 'animal_sounds',
      title: 'Animal-s-Quiz',
      description: 'Guess animals by their sounds',
      iconPath: AppImages.aniImage,
      category: 'Animals',
      color: AppColors.animals,
      onTap: () {
        // Navigation should be handled where context is available
      },
    ),
  ];

}
