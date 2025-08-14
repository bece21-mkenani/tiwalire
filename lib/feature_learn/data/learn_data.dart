import 'package:flutter/material.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/feature_learn/models/learning_category.dart';


class LearnData {
  static List<LearningCategory> categories = [
    LearningCategory(
      id: 'alphabet',
      title: 'Alphabet & Spelling',
      description:
          'Learn letters, sounds, and build your first words with fun interactive games',
      iconPath: AppImages.alpImage,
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

      color: AppColors.shapes,
      lightColor: Color.alphaBlend(
        AppColors.shapes.withAlpha(25),
        Colors.white,
      ),
    ),
  ];
}
