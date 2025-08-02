import 'package:flutter/material.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/app_images.dart';
import '../models/learning_category.dart';

class LearnData {
  static List<LearningCategory> categories = [
    LearningCategory(
      id: 'alphabet',
      title: 'Alphabet & Spelling',
      description:
          'Learn letters, sounds, and build your first words with fun interactive games',
      iconPath: AppImages.alpImage,
      progress: 65,
      color: AppColors.alphabet,
      lightColor: Color.alphaBlend(
        AppColors.alphabet.withAlpha(25),
        Colors.white,
      ),
    ),
    LearningCategory(
      id: 'numbers',
      title: 'Numbers & Counting',
      description:
          'Discover numbers, counting, and simple math through playful activities',
      iconPath: AppImages.numImage,
      progress: 40,
      color: AppColors.numbers,
      lightColor: Color.alphaBlend(
        AppColors.numbers.withAlpha(25),
        Colors.white,
      ),
    ),
    LearningCategory(
      id: 'shapes',
      title: 'Shapes & Colors',
      description: 'Explore colorful shapes, patterns, and artistic creativity',
      iconPath: AppImages.shapImage,
      progress: 80,
      color: AppColors.shapes,
      lightColor: Color.alphaBlend(
        AppColors.shapes.withAlpha(25),
        Colors.white,
      ),
    ),
    LearningCategory(
      id: 'animals',
      title: 'Animals & Nature',
      description:
          'Meet amazing animals and learn about the natural world around us',
      iconPath: AppImages.aniImage,
      progress: 25,
      color: AppColors.animals,
      lightColor: Color.alphaBlend(
        AppColors.animals.withAlpha(25),
        Colors.white,
      ),
    ),
    LearningCategory(
      id: 'daily-life',
      title: 'Daily Life & Hygiene',
      description: 'Build healthy habits and learn important life skills',
      iconPath: AppImages.hygImage,
      progress: 90,
      color: AppColors.dailyLife,
      lightColor: Color.alphaBlend(
        AppColors.dailyLife.withAlpha(25),
        Colors.white,
      ),
    ),
  ];
}
