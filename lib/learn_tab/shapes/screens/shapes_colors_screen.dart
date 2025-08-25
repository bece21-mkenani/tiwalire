import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/achive_provider.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/learn_tab/shapes/data/shapes_repository.dart';
import 'package:tiwalire/learn_tab/shapes/widgets/shape_canvas.dart';

class ShapesColorsScreen extends StatefulWidget {
  const ShapesColorsScreen({super.key});

  @override
  State<ShapesColorsScreen> createState() => _ShapesColorsScreenState();
}

class _ShapesColorsScreenState extends State<ShapesColorsScreen> {
  final GlobalKey<ShapeCanvasState> _canvasKey = GlobalKey<ShapeCanvasState>();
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
      if ((userProgress['shapes'] ?? 0) >= 6) {
        setState(() {
          _isCompleted = true;
        });
      }
    }
  }

  void _clearAndChangeShape(Function changeShape) {
    _canvasKey.currentState?.clearCanvas();
    changeShape();
  }

  @override
  Widget build(BuildContext context) {
    final shapeProvider = Provider.of<ShapeProvider>(context);
    final currentShape = shapeProvider.currentShape;
    final activeUser = Provider.of<UserProvider>(
      context,
      listen: false,
    ).activeUser;

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: ImosysTextWidget(
          text: 'Learn: ${currentShape.name}',
          fontWeight: FontWeight.bold,
          color: AppColors.white,
          size: 24,
        ),
        backgroundColor: Colors.orange[800],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: currentShape.color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentShape.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          ImosysTextWidget(
                            text: 'Color: ${currentShape.colorName}',
                            size: 18,
                            color: Colors.grey[900],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ImosysTextWidget(
                    text: 'Trace the ${currentShape.name} below!',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.orange[800],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: ShapeCanvas(key: _canvasKey, shape: currentShape),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: shapeProvider.isLastShape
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

                                userProgress['shapes'] = 6;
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
                          icon: const Icon(Icons.arrow_back, size: 30),
                          onPressed: () =>
                              _clearAndChangeShape(shapeProvider.previousShape),
                          style: IconButton.styleFrom(
                            foregroundColor: Colors.orange[800],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.arrow_forward, size: 30),
                          onPressed: () =>
                              _clearAndChangeShape(shapeProvider.nextShape),
                          style: IconButton.styleFrom(
                            foregroundColor: Colors.orange[800],
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
