import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/back_end/widgets/header_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/strings.dart';
import 'package:tiwalire/feature_play/providers/game_data.dart';
import 'package:tiwalire/feature_play/widgets/game_grid.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';
import 'package:tiwalire/utilities/slide_left.dart';

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scafordbgcolor,
      appBar: AppBar(
        backgroundColor: AppColors.tertiary,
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
            icon: const Icon(
              Icons.account_circle_outlined,
              size: 30,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                SlideLeftRoute(page: const ProfileManagerScreen()),
              );
            },
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             // HeaderWidget
              HeaderWidget(
                icon: Icons.games,
                badgeText: Strings.readyToplay,
                emoji: "🎮",
                iconColor: AppColors.primary,
                titleText: Strings.playText,
              ),
              // All Games Section
              Center(
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ImosysTextWidget(
                    text: 'All Mini-Games',
                    align: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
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
    );
  }
}
