import 'package:flutter/material.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/feature_achieve/models/achievement_model.dart';
import 'package:tiwalire/constants/app_colors.dart';

class AchievementData {
  static List<Achievement> allAchievements = [
    Achievement(
      id: 'first_steps',
      title: 'First Steps',
      description: 'Complete your first lesson',
      iconPath: AppImages.firstStepImage,
      pointsRequired: 100,
      unlocked: false,
      color: AppColors.primary,
    ),
    Achievement(
      id: 'alphabet_master',
      title: 'Alphabet Master',
      description: 'Learn all letters',
      iconPath: AppImages.alphMasterImage,
      pointsRequired: 500,
      unlocked: true,
      color: AppColors.alphabet,
    ),
    Achievement(
      id: 'math_whiz',
      title: 'Math Whiz',
      description: 'Complete 50 math challenges',
      iconPath: AppImages.mathImage,
      pointsRequired: 800,
      unlocked: false,
      color: AppColors.numbers,
    ),
    Achievement(
      id: 'shape_explorer',
      title: 'Shape Explorer',
      description: 'Identify all shapes',
      iconPath: AppImages.shapeImage,
      pointsRequired: 300,
      unlocked: false,
      color: AppColors.shapes,
    ),
    Achievement(
      id: 'animal_lover',
      title: 'Animal Lover',
      description: 'Learn 50 animals',
      iconPath: AppImages.animalsImage,
      pointsRequired: 600,
      unlocked: false,
      color: AppColors.animals,
    ),
    Achievement(
      id: 'reading_champ',
      title: 'Reading Champ',
      description: 'Read 100 words',
      iconPath: AppImages.readingImage,
      pointsRequired: 1000,
      unlocked: false,
      color: AppColors.dailyLife,
    ),
    Achievement(
      id: 'puzzle_solver',
      title: 'Puzzle Solver',
      description: 'Complete 30 puzzles',
      iconPath: AppImages.puzzleImage,
      pointsRequired: 700,
      unlocked: false,
      color: AppColors.primary,
    ),
    Achievement(
      id: 'star_collector',
      title: 'Star Collector',
      description: 'Earn 500 stars',
      iconPath: AppImages.starImage,
      pointsRequired: 500,
      unlocked: true,
      color: Colors.amber,
    ),
  ];

  static int get totalPoints {
    return allAchievements.fold(
      0,
      (sum, achievement) =>
          sum + (achievement.unlocked ? achievement.pointsRequired : 0),
    );
  }

  static int get totalStars {
    return allAchievements.where((a) => a.unlocked).length;
  }
}
