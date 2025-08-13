import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_learn/providers/learn_data.dart';
import 'package:tiwalire/feature_learn/widgets/learning_card.dart';
import 'package:tiwalire/feature_learn/widgets/progress_widget.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';
import 'package:tiwalire/feature_study/screens/study_screen.dart';
import 'package:tiwalire/learn_tab/alphabet/screens/alphabet_screen.dart';
import 'package:tiwalire/learn_tab/numbers/screens/number_screen.dart';
import 'package:tiwalire/learn_tab/shapes/data/shapes_repository.dart';
import 'package:tiwalire/learn_tab/shapes/screens/shapes_colors_screen.dart';
import 'package:confetti/confetti.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  void _showCongratsDialog() {
    final confettiController = ConfettiController(
      duration: const Duration(seconds: 5),
    );

    confettiController.play();

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              ConfettiWidget(
                confettiController: confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                emissionFrequency: 0.08,
                numberOfParticles: 12,
                gravity: 0.3,
                colors: const [Colors.pink, Colors.purple, Colors.orange],
                createParticlePath: _flowerParticlePath, // flower shape
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.emoji_events, size: 60, color: Colors.orange),
                    SizedBox(height: 10),
                    ImosysTextWidget(
                      text: "Congratulations!",
                      size: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    SizedBox(height: 8),
                    ImosysTextWidget(
                      text: "You unlocked a new achievement!",
                      align: TextAlign.center,
                      size: 16,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ).then((_) {
      confettiController.stop();
      confettiController.dispose();
    });
  }

  Path _flowerParticlePath(Size size) {
    final path = Path();
    path.addOval(Rect.fromCircle(center: const Offset(0, 0), radius: 8));
    return path;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: ImosysTextWidget(
          text: 'Time to Learn',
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Header Section
              Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Color.alphaBlend(
                        Colors.white.withAlpha(204),
                        Colors.transparent,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Color.alphaBlend(
                            AppColors.primary.withAlpha(25),
                            Colors.transparent,
                          ),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(
                          Icons.menu_book,
                          color: AppColors.primary,
                          size: 24,
                        ),
                        SizedBox(width: 8),
                        ImosysTextWidget(
                          text: 'Ready to Learn?',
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
                        const TextSpan(text: "Let's Learn\nTogether! "),
                        TextSpan(
                          text: "📚",
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(fontSize: 48),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: ImosysTextWidget(
                      text:
                          'Explore fun subjects, play interactive games, and build amazing skills at your own pace',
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
                  const SizedBox(height: 32),
                  const ProgressWidget(
                    progress: 80,
                    title: 'Your Learning Progress',
                  ),
                  const SizedBox(height: 40),
                ],
              ),

              // Categories Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: MediaQuery.of(context).size.width < 600
                      ? 1
                      : 3,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: LearnData.categories.length,
                itemBuilder: (context, index) {
                  return LearningCard(
                    category: LearnData.categories[index],
                    onTap: () {
                      if (LearnData.categories[index].id == 'alphabet') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => AlphabetScreen()),
                        );
                      } else if (LearnData.categories[index].id == 'numbers') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => NumberScreen()),
                        );
                      } else if (LearnData.categories[index].id == 'shapes') {
                        final allShapes = ShapesRepository.getShapes();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ShapesColorsScreen(
                              shapes: allShapes,
                              initialIndex: index,
                            ),
                          ),
                        );
                      }
                    },
                  );
                },
              ),

              // Achievements Section
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Color.alphaBlend(
                    Colors.white.withAlpha(229),
                    Colors.transparent,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Color.alphaBlend(
                        AppColors.primary.withAlpha(25),
                        Colors.transparent,
                      ),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.emoji_events,
                            color: Colors.white,
                            size: 24,
                          ),
                          const SizedBox(width: 8),
                          // ⭐ Wrapped with GestureDetector
                          GestureDetector(
                            onTap: _showCongratsDialog,
                            child: const ImosysTextWidget(
                              text: 'Your Achievements',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const ImosysTextWidget(
                      text: 'Keep up the amazing work! 🌟',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                      align: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    const ImosysTextWidget(
                      text:
                          "You're doing fantastic! Continue learning to unlock new achievements and rewards.",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                      align: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 8,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => StudyScreen(),
                                    ),
                                  );
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: const [
                                    Icon(Icons.menu_book),
                                    SizedBox(width: 8),
                                    ImosysTextWidget(
                                      text: 'Continue Learning',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
