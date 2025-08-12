import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/learn_tab/shapes/models/shape_model.dart';
import 'package:tiwalire/learn_tab/shapes/widgets/shape_canvas.dart';

class ShapesColorsScreen extends StatefulWidget {
  final List<ShapeModel> shapes;
  final int initialIndex;

  const ShapesColorsScreen({
    super.key,
    required this.shapes,
    this.initialIndex = 0,
  });

  @override
  State<ShapesColorsScreen> createState() => _ShapesColorsScreenState();
}

class _ShapesColorsScreenState extends State<ShapesColorsScreen> {
  late int _currentIndex;
  bool _showHint = true;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _goToNextShape() {
    if (_currentIndex < widget.shapes.length - 1) {
      setState(() => _currentIndex++);
    }
  }

  void _goToPreviousShape() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    }
  }

  ShapeModel get currentShape => widget.shapes[_currentIndex];

  @override
  Widget build(BuildContext context) {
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
        actions: [
          IconButton(
            icon: Icon(_showHint ? Icons.visibility : Icons.visibility_off),
            onPressed: () => setState(() => _showHint = !_showHint),
            tooltip: 'Toggle Guide',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Shape info header
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  // Shape name and color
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

                  // Learning prompt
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

            // Drawing canvas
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
                    child: ShapeCanvas(shape: currentShape),
                  ),
                ),
              ),
            ),

            // Navigation controls
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Previous arrow
                  IconButton(
                    icon: const Icon(Icons.arrow_back, size: 30),
                    onPressed: _goToPreviousShape,
                    style: IconButton.styleFrom(
                      foregroundColor: Colors.orange[800],
                      padding: const EdgeInsets.all(12),
                    ),
                  ),

                  // Next arrow
                  IconButton(
                    icon: const Icon(Icons.arrow_forward, size: 30),
                    onPressed: _goToNextShape,
                    style: IconButton.styleFrom(
                      foregroundColor: Colors.orange[800],
                      padding: const EdgeInsets.all(12),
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
