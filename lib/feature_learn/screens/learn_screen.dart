import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/back_end/widgets/header_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/strings.dart';
import 'package:tiwalire/feature_learn/data/learn_data.dart';
import 'package:tiwalire/feature_learn/widgets/learning_card.dart';
import 'package:tiwalire/feature_learn/widgets/progress_widget.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';
import 'package:tiwalire/feature_study/screens/study_screen.dart';
import 'package:tiwalire/learn_tab/alphabet/providers/alphabet_provider.dart';
import 'package:tiwalire/learn_tab/alphabet/screens/alphabet_screen.dart';
import 'package:tiwalire/learn_tab/numbers/providers/number_provider.dart';
import 'package:tiwalire/learn_tab/numbers/screens/number_screen.dart';
import 'package:tiwalire/learn_tab/shapes/data/shapes_repository.dart';
import 'package:tiwalire/learn_tab/shapes/screens/shapes_colors_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final activeUser = userProvider.activeUser;

    if (activeUser == null) {
      return const ProfileManagerScreen();
    }

    return Scaffold(
      backgroundColor: AppColors.scafordbgcolor,
      appBar: AppBar(
        backgroundColor: AppColors.tertiary,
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
                MaterialPageRoute(
                  builder: (context) => const ProfileManagerScreen(),
                ),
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
              ValueListenableBuilder(
                valueListenable: Hive.box(
                  'progressBox',
                ).listenable(keys: [activeUser.id]),
                builder: (context, box, widget) {
                  final appData = AppDataProvider(userId: activeUser.id);
                  return Column(
                    children: [
                      const HeaderWidget(
                        icon: Icons.menu_book,
                        iconColor: AppColors.primary,
                        badgeText: Strings.readyTolearn,
                        titleText: Strings.letsLearn,
                        emoji: "📚",
                      ),
                      ProgressWidget(
                        progressPercent: appData.progressPercentage,
                        title: 'Your Learning Progress',
                        progress: appData.progress,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 40),
              ValueListenableBuilder(
                valueListenable: Hive.box(
                  'progressBox',
                ).listenable(keys: [activeUser.id]),
                builder: (context, box, widget) {
                  final Map<dynamic, dynamic>? userProgress = box.get(
                    activeUser.id,
                  );
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: MediaQuery.of(context).size.width < 600
                          ? 1
                          : 3,
                      childAspectRatio: 0.76,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: LearnData.categories.length,
                    itemBuilder: (context, index) {
                      final category = LearnData.categories[index];
                      final progress = userProgress?[category.id] ?? 0;
                      int totalItems;
                      switch (category.id) {
                        case 'alphabet':
                          totalItems = 26;
                          break;
                        case 'numbers':
                          totalItems = 10;
                          break;
                        case 'shapes':
                          totalItems = 7;
                          break;
                        default:
                          totalItems = 1;
                      }

                      return LearningCard(
                        category: category,
                        progress: progress,
                        totalItems: totalItems,
                        onTap: () {
                          Widget screenWithProvider;

                          switch (category.id) {
                            case 'alphabet':
                              screenWithProvider = ChangeNotifierProvider(
                                create: (_) =>
                                    AlphabetProvider(userId: activeUser.id),
                                child: const AlphabetScreen(),
                              );
                              break;
                            case 'numbers':
                              screenWithProvider = ChangeNotifierProvider(
                                create: (_) =>
                                    NumberProvider(userId: activeUser.id),
                                child: const NumberScreen(),
                              );
                              break;
                            case 'shapes':
                              screenWithProvider = ChangeNotifierProvider(
                                create: (_) =>
                                    ShapeProvider(userId: activeUser.id),
                                child: const ShapesColorsScreen(),
                              );
                              break;
                            default:
                              return;
                          }

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => screenWithProvider,
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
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
                    const SizedBox(height: 24),
                    const ImosysTextWidget(
                      text: 'Keep up the amazing work! 🌟',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepGreen,
                      ),
                      align: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    const ImosysTextWidget(
                      text: Strings.achieveText,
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
                                      builder: (_) => const StudyScreen(),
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
