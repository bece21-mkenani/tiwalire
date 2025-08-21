
import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/learn_tab/shapes/data/shapes_repository.dart';
import 'package:tiwalire/learn_tab/shapes/widgets/shape_canvas.dart';
import 'package:tiwalire/utilities/app_tills.dart';


class ShapesColorsScreen extends StatelessWidget {
  // The constructor is simplified and no longer takes 'shapes'
  const ShapesColorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shapeProvider = Provider.of<ShapeProvider>(context);
    final currentShape = shapeProvider.currentShape;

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
            // Shape info header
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
                          border: Border.all(color: Colors.grey.shade300, width: 2),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentShape.name,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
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
                    style: TextStyle(fontSize: 18, color: Colors.orange[800], fontStyle: FontStyle.italic),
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
                      BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 10, spreadRadius: 2),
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
              child: shapeProvider.isLastShape
                  ? SizedBox(
                    width: double.infinity,
                    child: FloatingActionButton(
                      backgroundColor: AppColors.tertiary,
                      foregroundColor:AppColors.white,
                      onPressed: () {
                        AppUtils.completeGame(context);
                        Navigator.of(context).pop();
                      },
                      child: ImosysTextWidget(text: 'Complete',size: 18,color: AppColors.white,),
                    ),
                  )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, size: 30),
                          onPressed: shapeProvider.previousShape,
                          style: IconButton.styleFrom(foregroundColor: Colors.orange[800]),
                        ),
                        IconButton(
                          icon: const Icon(Icons.arrow_forward, size: 30),
                          onPressed: shapeProvider.nextShape,
                          style: IconButton.styleFrom(foregroundColor: Colors.orange[800]),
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