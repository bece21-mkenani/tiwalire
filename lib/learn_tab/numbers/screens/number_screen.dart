import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/achive_provider.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/learn_tab/numbers/providers/number_provider.dart';
import 'package:tiwalire/learn_tab/numbers/widgets/number_card.dart';

class NumberScreen extends StatefulWidget {
  const NumberScreen({super.key});

  @override
  State<NumberScreen> createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
  final AudioPlayer player = AudioPlayer();
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _checkInitialCompletion();
  }

  void _checkInitialCompletion() {
    final activeUser = Provider.of<UserProvider>(
      context,
      listen: false,
    ).activeUser;
    if (activeUser != null) {
      final progressBox = Hive.box('progressBox');
      final userProgress =
          progressBox.get(activeUser.id, defaultValue: {}) as Map;
      if ((userProgress['numbers'] ?? 0) >= 9) {
        setState(() {
          _isCompleted = true;
        });
      }
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final numberProvider = Provider.of<NumberProvider>(context);
    final current = numberProvider.currentNumber;
    final activeUser = Provider.of<UserProvider>(
      context,
      listen: false,
    ).activeUser;

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const ImosysTextWidget(
          text: "Number Learning",
          size: 24,
          color: AppColors.white,
        ),
        backgroundColor: Colors.orange[800],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Expanded(
            flex: 4,
            child: NumberCard(
              numberModel: current,
              onTapSound: () => player.play(AssetSource(current.soundAsset)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: numberProvider.isLastNumber
                ? SizedBox(
                    width: double.infinity,
                    child: FloatingActionButton(
                      backgroundColor: _isCompleted
                          ? Colors.grey
                          : AppColors.tertiary,
                      foregroundColor: AppColors.white,
                      onPressed: _isCompleted
                          ? null
                          : () {
                              if (activeUser == null) return;

                              setState(() {
                                _isCompleted = true;
                              });

                              final appData = Provider.of<AppDataProvider>(
                                context,
                                listen: false,
                              );
                              final achievementProvider =
                                  Provider.of<AchievementProvider>(
                                    context,
                                    listen: false,
                                  );
                              final progressBox = Hive.box('progressBox');
                              final userProgress =
                                  progressBox.get(
                                        activeUser.id,
                                        defaultValue: {},
                                      )
                                      as Map;

                              userProgress['numbers'] = 9;
                              progressBox.put(activeUser.id, userProgress);

                              appData.incrementDailyCompleted();

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.green,
                                  content: ImosysTextWidget(
                                    text:
                                        'Great job! Your daily progress has been updated.',
                                    size: 18,
                                    align: TextAlign.center,
                                    color: AppColors.white,
                                  ),
                                ),
                              );

                              final latestProgress =
                                  progressBox.get(
                                        activeUser.id,
                                        defaultValue: {},
                                      )
                                      as Map;
                              final bool isAlphabetComplete =
                                  (latestProgress['alphabet'] ?? 0) >= 25;
                              final bool isNumbersComplete =
                                  (latestProgress['numbers'] ?? 0) >= 9;
                              final bool isShapesComplete =
                                  (latestProgress['shapes'] ?? 0) >= 6;

                              if (isAlphabetComplete &&
                                  isNumbersComplete &&
                                  isShapesComplete) {
                                achievementProvider.unlockAllGames(
                                  activeUser.id,
                                );
                              }

                              Future.delayed(
                                const Duration(milliseconds: 500),
                                () {
                                  if (mounted) {
                                    Navigator.of(context).pop();
                                  }
                                },
                              );
                            },
                      child: ImosysTextWidget(
                        text: _isCompleted ? 'Completed' : 'Complete',
                        size: 18,
                        color: AppColors.white,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, size: 40),
                        onPressed: numberProvider.previousNumber,
                        color: Colors.orange[800],
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward, size: 40),
                        onPressed: numberProvider.nextNumber,
                        color: Colors.orange[800],
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
