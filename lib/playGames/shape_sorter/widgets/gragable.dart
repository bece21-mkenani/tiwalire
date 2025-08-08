import 'package:flutter/material.dart';
import 'dart:math';
import 'package:tiwalire/playGames/shape_sorter/models/shape_model.dart';
import 'package:tiwalire/playGames/shape_sorter/widgets/shape_widget.dart';



class DraggableShape extends StatefulWidget {
  final ShapeData shapeData;
  final ShapeData targetShape;
  final Function(bool) onMatch;
  final Random random;

  const DraggableShape({
    super.key,
    required this.shapeData,
    required this.targetShape,
    required this.onMatch,
    required this.random,
  });

  @override
  State<DraggableShape> createState() => _DraggableShapeState();
}

class _DraggableShapeState extends State<DraggableShape> {
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: _isDragging ? null : widget.random.nextInt(250).toDouble(),
      top: _isDragging ? null : widget.random.nextInt(250).toDouble(),
      child: Draggable(
        data: widget.shapeData.shape,
        feedback: ShapeWidget(shapeData: widget.shapeData, size: 80),
        childWhenDragging: Opacity(
          opacity: 0.5,
          child: ShapeWidget(shapeData: widget.shapeData),
        ),
        onDragStarted: () => setState(() => _isDragging = true),
        onDragEnd: (details) {
          setState(() => _isDragging = false);
          widget.onMatch(_checkMatch(details.offset));
        },
        child: ShapeWidget(shapeData: widget.shapeData),
      ),
    );
  }

  bool _checkMatch(Offset position) {
    final double dropZoneY = MediaQuery.of(context).size.height * 0.8;
    final bool inDropZone = position.dy > dropZoneY;
    final bool isCorrect = widget.shapeData.shape == widget.targetShape.shape;

    return inDropZone && isCorrect;
  }
}