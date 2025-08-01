import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/app_images.dart';
import '../models/learning_category.dart';
import '../widgets/learning_card.dart';
import '../widgets/progress_widget.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final List<LearningCategory> categories = [
    LearningCategory(
      id: 'alphabet',
      title: 'Alphabet & Spelling',
      description: 'Learn letters, sounds, and build your first words with fun interactive games',
      iconPath: 'assets/images/alphImage.jpg',
      progress: 65,
      color: AppColors.alphabet,
      lightColor: Color.alphaBlend(AppColors.alphabet.withAlpha(25), Colors.white),
    ),
    LearningCategory(
      id: 'numbers',
      title: 'Numbers & Counting',
      description: 'Discover numbers, counting, and simple math through playful activities',
      iconPath: AppImages.numImage,
      progress: 40,
      color: AppColors.numbers,
      lightColor: Color.alphaBlend(AppColors.numbers.withAlpha(25), Colors.white),
    ),
    LearningCategory(
      id: 'shapes',
      title: 'Shapes & Colors',
      description: 'Explore colorful shapes, patterns, and artistic creativity',
      iconPath: AppImages.shapImage,
      progress: 80,
      color: AppColors.shapes,
      lightColor: Color.alphaBlend(AppColors.shapes.withAlpha(25), Colors.white),
    ),
    LearningCategory(
      id: 'animals',
      title: 'Animals & Nature',
      description: 'Meet amazing animals and learn about the natural world around us',
      iconPath: AppImages.aniImage,
      progress: 25,
      color: AppColors.animals,
      lightColor: Color.alphaBlend(AppColors.animals.withAlpha(25), Colors.white),
    ),
    LearningCategory(
      id: 'daily-life',
      title: 'Daily Life & Hygiene',
      description: 'Build healthy habits and learn important life skills',
      iconPath: AppImages.hygImage,
      progress: 90,
      color: AppColors.dailyLife,
      lightColor: Color.alphaBlend(AppColors.dailyLife.withAlpha(25), Colors.white),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: Text(
          'Time to Learn',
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
            onPressed: () {},
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header Section
                Column(
                  children: [
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: Color.alphaBlend(Colors.white.withAlpha(204), Colors.transparent),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Color.alphaBlend(AppColors.primary.withAlpha(25), Colors.transparent),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.menu_book, color: AppColors.primary, size: 24),
                          SizedBox(width: 8),
                          Text(
                            'Ready to Learn?',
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
                            style: GoogleFonts.lato(textStyle: const TextStyle(fontSize: 48)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                     Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        'Explore fun subjects, play interactive games, and build amazing skills at your own pace',
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 20,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 32),
                    const ProgressWidget(progress: 60.0, title: 'Your Learning Progress'),
                    const SizedBox(height: 40),
                  ],
                ),

                // Categories Grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.width < 600 ? 1 : 3,
                    childAspectRatio: 0.8,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return LearningCard(category: categories[index]);
                  },
                ),

                // Achievements Section
                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Color.alphaBlend(Colors.white.withAlpha(229), Colors.transparent),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Color.alphaBlend(AppColors.primary.withAlpha(25), Colors.transparent),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.emoji_events, color: Colors.white, size: 24),
                            SizedBox(width: 8),
                            Text(
                              'Your Achievements',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Keep up the amazing work! 🌟',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "You're doing fantastic! Continue learning to unlock new achievements and rewards.",
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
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
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: const [
                                    Icon(Icons.menu_book),
                                    SizedBox(width: 8),
                                    Text(
                                      'Continue Learning',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.primary,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  side: const BorderSide(color: AppColors.primary),
                                ),
                                child: const Text(
                                  'View Progress',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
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
      ),
    );
  }
}