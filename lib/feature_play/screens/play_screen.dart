import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_play/providers/game_data.dart';
import 'package:tiwalire/feature_play/widgets/game_category_card.dart';
import 'package:tiwalire/feature_play/widgets/game_grid.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: ImosysTextWidget(
          text: 'Play Games',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined, size: 30, color: Colors.white),
             onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileManagerScreen()),
              );
            },
          ),
        ],
      ),

      
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.games, color: AppColors.primary, size: 24),
                            SizedBox(width: 8),
                            ImosysTextWidget(
                              text: 'Fun Games',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            height: 1.1,
                          ),
                          children: [
                            const TextSpan(text: "Let's Play\nTogether! "),
                            TextSpan(
                              text: "🎮",
                              style: GoogleFonts.lato(textStyle: const TextStyle(fontSize: 48)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                       Padding(
                        padding: EdgeInsets.symmetric(horizontal: 32),
                        child: ImosysTextWidget(
                          text: 'Play fun mini-games, earn stars, and learn new things!',
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              color: AppColors.textSecondary,
                              height: 1.4,
                            ),
                          ),
                          align: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Categories Section
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ImosysTextWidget(
                    text: 'Game Categories',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                
                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      GameCategoryCard(
                        title: 'Alphabet',
                        icon: Icons.abc,
                        color: AppColors.alphabet,
                      ),
                      SizedBox(width: 16),
                      GameCategoryCard(
                        title: 'Numbers',
                        icon: Icons.numbers,
                        color: AppColors.numbers,
                      ),
                      SizedBox(width: 16),
                      GameCategoryCard(
                        title: 'Shapes',
                        icon: Icons.shape_line,
                        color: AppColors.shapes,
                      ),
                      SizedBox(width: 16),
                      GameCategoryCard(
                        title: 'Animals',
                        icon: Icons.pets,
                        color: AppColors.animals,
                      ),
                      SizedBox(width: 16),
                      GameCategoryCard(
                        title: 'Memory',
                        icon: Icons.memory,
                        color: AppColors.dailyLife,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // All Games Section
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ImosysTextWidget(text: 
                    'All Mini-Games',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Game Grid
                GameGrid(games: GameData.allGames),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}