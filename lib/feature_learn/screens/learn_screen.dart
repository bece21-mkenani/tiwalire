// ignore_for_file: deprecated_member_use, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiwalire/constants/app_colors.dart';
import '../models/learning_category.dart';
import '../widgets/learning_card.dart';
import '../widgets/progress_widget.dart';



class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override

  _LearnScreenState createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen>
    with TickerProviderStateMixin {
  late AnimationController _headerAnimationController;
  late AnimationController _cardsAnimationController;
  late Animation<double> _headerFadeAnimation;
  late Animation<Offset> _headerSlideAnimation;

  final List<LearningCategory> categories = [
    LearningCategory(
      id: 'alphabet',
      title: 'Alphabet & Spelling',
      description: 'Learn letters, sounds, and build your first words with fun interactive games',
      iconPath: 'assets/images/images0.jpg',
      progress: 65,
      color: AppColors.alphabet,
      // ignore: duplicate_ignore
      lightColor: AppColors.alphabet.withOpacity(0.1),
    ),
    LearningCategory(
      id: 'numbers',
      title: 'Numbers & Counting',
      description: 'Discover numbers, counting, and simple math through playful activities',
      iconPath: 'assets/images/images1.jpg',
      progress: 40,
      color: AppColors.numbers,
      lightColor: AppColors.numbers.withOpacity(0.1),
    ),
    LearningCategory(
      id: 'shapes',
      title: 'Shapes & Colors',
      description: 'Explore colorful shapes, patterns, and artistic creativity',
      iconPath: 'assets/images/images1.jpg',
      progress: 80,
      color: AppColors.shapes,
      lightColor: AppColors.shapes.withOpacity(0.1),
    ),
    LearningCategory(
      id: 'animals',
      title: 'Animals & Nature',
      description: 'Meet amazing animals and learn about the natural world around us',
      iconPath: 'assets/images/images1.jpg',
      progress: 25,
      color: AppColors.animals,
      lightColor: AppColors.animals.withOpacity(0.1),
    ),
    LearningCategory(
      id: 'daily-life',
      title: 'Daily Life & Hygiene',
      description: 'Build healthy habits and learn important life skills',
      iconPath: 'assets/images/images1.jpg',
      progress: 90,
      color: AppColors.dailyLife,
      lightColor: AppColors.dailyLife.withOpacity(0.1),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _headerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _cardsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _headerFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _headerAnimationController,
      curve: Curves.easeOut,
    ));

    _headerSlideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _headerAnimationController,
      curve: Curves.easeOut,
    ));

    // Start animations
    _headerAnimationController.forward();
    _cardsAnimationController.forward();
  }

  @override
  void dispose() {
    _headerAnimationController.dispose();
    _cardsAnimationController.dispose();
    super.dispose();
  }

  double get totalProgress {
    return categories.map((c) => c.progress).reduce((a, b) => a + b) / categories.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: Text(
          'TiwalireApp',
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
            onPressed: () {},
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header
                SlideTransition(
                  position: _headerSlideAnimation,
                  child: FadeTransition(
                    opacity: _headerFadeAnimation,
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        
                        // App Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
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
                              Icon(
                                Icons.menu_book,
                                color: AppColors.primary,
                                size: 24,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Flutter Learn',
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
                        
                        // Title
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
                        
                        // Subtitle
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            'Explore fun subjects, play interactive games, and build amazing skills at your own pace',
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.textSecondary,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Progress Widget
                        ProgressWidget(progress: totalProgress),
                        
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
                
                // Learning Categories Grid
                AnimatedBuilder(
                  animation: _cardsAnimationController,
                  builder: (context, child) {
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: MediaQuery.of(context).size.width < 600 ? 1: 3,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final delay = index * 0.1;
                        final animation = Tween<double>(
                          begin: 0.0,
                          end: 1.0,
                        ).animate(CurvedAnimation(
                          parent: _cardsAnimationController,
                          curve: Interval(delay, 1.0, curve: Curves.easeOut),
                        ));
                        
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.3),
                              end: Offset.zero,
                            ).animate(animation),
                            child: LearningCard(
                              category: categories[index],
                              onTap: () => _onCategoryTap(categories[index]),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
                
                const SizedBox(height: 40),
                
                // Achievement Section
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.1),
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
                          children: const [
                            Icon(
                              Icons.emoji_events,
                              color: Colors.white,
                              size: 24,
                            ),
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                         Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () => _continueLearning(),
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
                              const SizedBox(width: 16),
                              OutlinedButton(
                                onPressed: () => _viewProgress(),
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

  void _onCategoryTap(LearningCategory category) {
    // Navigate to specific learning module
  }

  void _continueLearning() {
    // Navigate to next lesson or recommended activity
  }

  void _viewProgress() {
    // Navigate to progress/analytics screen
  }
}
