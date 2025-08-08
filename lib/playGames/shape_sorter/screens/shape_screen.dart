// shape_sorter_screen.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/playGames/shape_sorter/models/shape_model.dart';
import 'package:tiwalire/playGames/shape_sorter/provider/shape_provider.dart';
import 'package:tiwalire/playGames/shape_sorter/widgets/gragable.dart';
import 'package:tiwalire/playGames/shape_sorter/widgets/shape_widget.dart';

class ShapeSorterScreen extends StatefulWidget {
  const ShapeSorterScreen({super.key});

  @override
  State<ShapeSorterScreen> createState() => _ShapeSorterScreenState();
}

class _ShapeSorterScreenState extends State<ShapeSorterScreen> {
  final Random _random = Random();
  late ShapeData _targetShape;
  late List<ShapeData> _shapesInContainer;
  bool _gameActive = true;
  int _successCount = 0;
  int _attempts = 0;

  @override
  void initState() {
    super.initState();
    _generateNewRound();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShapeSorterProvider>().initSound();
    });
  }

  void _generateNewRound() {
    // Generate a random target shape
    final List<ShapeType> allShapes = ShapeType.values;
    final List<Color> colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.purple,
    ];

    _targetShape = ShapeData(
      shape: allShapes[_random.nextInt(allShapes.length)],
      color: colors[_random.nextInt(colors.length)],
    );

    // Generate 5 random shapes including the target
    _shapesInContainer = [];
    for (int i = 0; i < 5; i++) {
      final randomShape = allShapes[_random.nextInt(allShapes.length)];
      final randomColor = colors[_random.nextInt(colors.length)];
      _shapesInContainer.add(ShapeData(shape: randomShape, color: randomColor));
    }

    // Ensure the target shape is included
    if (!_shapesInContainer.any((shape) => shape.shape == _targetShape.shape)) {
      _shapesInContainer[0] = _targetShape;
    }

    // Shuffle the shapes
    _shapesInContainer.shuffle();
  }

  void _handleShapeMatch(bool isMatch) {
    final provider = context.read<ShapeSorterProvider>();

    setState(() {
      _attempts++;
      if (isMatch) _successCount++;
      _gameActive = false;
    });

    // Show snackbar feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: isMatch ? Colors.green : Colors.red,
        duration: const Duration(seconds: 2),
        content: ImosysTextWidget(
          text: isMatch ? 'Correct! Great job!' : 'Try again!',
          color: AppColors.offWhite,
          align: TextAlign.center,
          size: 16,
        ),
      ),
    );

    // Play sound effect
    if (isMatch) {
      provider.playSuccess();
    } else {
      provider.playFailure();
    }

    // Reset after delay
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        setState(() {
          _generateNewRound();
          _gameActive = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        await context.read<ShapeSorterProvider>().stopSound();
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.orange[50],
        appBar: AppBar(
          backgroundColor: Colors.orange[800],
          title: ImosysTextWidget(
            text: 'Shape Sorter',
            color: AppColors.white,
            size: 24,
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          actions: [
            Consumer<ShapeSorterProvider>(
              builder: (context, provider, _) => IconButton(
                icon: Icon(
                  provider.isSoundOn ? Icons.volume_up : Icons.volume_off,
                  color: Colors.white,
                ),
                onPressed: provider.toggleSound,
              ),
            ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImosysTextWidget(
                text: 'Matches: $_successCount/$_attempts',
                size: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green[600],
              ),
              const SizedBox(height: 20),

              // Target shape to match
              ImosysTextWidget(text: 'Match this shape:', size: 18),
              const SizedBox(height: 10),
              ShapeWidget(shapeData: _targetShape, size: 80, isTarget: true),

              const SizedBox(height: 30),
              // Instruction
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ImosysTextWidget(
                  text: 'Drag the matching shape to the bottom',
                  size: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange[800],
                ),
              ),

              const SizedBox(height: 30),
              // Shape container
              Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: _gameActive
                    ? Stack(
                        alignment: Alignment.center,
                        children: _shapesInContainer
                            .map(
                              (shapeData) => DraggableShape(
                                shapeData: shapeData,
                                targetShape: _targetShape,
                                onMatch: _handleShapeMatch,
                                random: _random,
                                key: ValueKey(shapeData.hashCode),
                              ),
                            )
                            .toList(),
                      )
                    : Center(
                        child: CircularProgressIndicator(
                          color: Colors.orange[800],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



