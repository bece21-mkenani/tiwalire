import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_achieve/models/achievement_model.dart';
import 'package:tiwalire/feature_achieve/providers/achievement_data.dart';
import 'package:tiwalire/feature_achieve/widgets/achievement_badge.dart';
import 'package:tiwalire/feature_achieve/widgets/points_summary.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final unlocked = AchievementData.allAchievements
        .where((a) => a.unlocked)
        .toList();
    final locked = AchievementData.allAchievements
        .where((a) => !a.unlocked)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: ImosysTextWidget(
          text: 'Achievements',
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
                MaterialPageRoute(builder: (context) => ProfileManagerScreen()),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.amber.shade100, Colors.orange.shade100],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Trophy Header
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.orange[800],
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.shade800,
                      blurRadius: 6,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    children: [
                      const Icon(
                        Icons.emoji_events,
                        size: 60,
                        color: Colors.amber,
                      ),
                      const SizedBox(height: 8),
                      ImosysTextWidget(
                        text: 'Trophy Room',
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Points Summary
              const PointsSummary(),

              // Achievements Grid
              Expanded(
                child: DefaultTabController(
                  length: 2,
                  child: Column(
                    children: [
                      TabBar(
                        labelColor: AppColors.textPrimary,
                        unselectedLabelColor: AppColors.textSecondary,
                        indicatorColor: Colors.amber,
                        tabs: const [
                          Tab(text: 'Unlocked'),
                          Tab(text: 'Locked'),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            // Unlocked Achievements
                            _buildAchievementsGrid(unlocked, true),

                            // Locked Achievements
                            _buildAchievementsGrid(locked, true),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAchievementsGrid(
    List<Achievement> achievements,
    bool isUnlocked,
  ) {
    if (achievements.isEmpty) {
      return Center(
        child: ImosysTextWidget(
          text: isUnlocked
              ? 'No achievements unlocked yet!'
              : 'All achievements unlocked!',
          style: const TextStyle(fontSize: 18, color: AppColors.textSecondary),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.45,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: achievements.length,
      itemBuilder: (context, index) {
        return Center(
          child: AchievementBadge(achievement: achievements[index]),
        );
      },
    );
  }
}
