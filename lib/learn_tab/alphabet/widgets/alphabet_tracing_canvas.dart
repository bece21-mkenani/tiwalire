// features/alphabet/widgets/alphabet_tracing_canvas.dart
// Allows child to trace the letter on screen and lets the parent screen clear it

import 'package:flutter/material.dart';

class AlphabetTracingCanvas extends StatefulWidget {
  final String letter;
  const AlphabetTracingCanvas({super.key, required this.letter});

  @override
  AlphabetTracingCanvasState createState() => AlphabetTracingCanvasState();
}

class AlphabetTracingCanvasState extends State<AlphabetTracingCanvas> {
  List<Offset> _points = [];

  // Function to clear the drawing (called from parent)
  void clearDrawing() {
    setState(() {
      _points.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          RenderBox box = context.findRenderObject() as RenderBox;
          _points.add(box.globalToLocal(details.globalPosition));
        });
      },
      onPanEnd: (_) => _points.add(Offset.zero),
      child: CustomPaint(
        painter: _TracingPainter(_points, widget.letter),
        size: Size.infinite,
      ),
    );
  }
}

class _TracingPainter extends CustomPainter {
  final List<Offset> points;
  final String letter;
  _TracingPainter(this.points, this.letter);

  @override
  void paint(Canvas canvas, Size size) {
    // Draw background letter
    final textPainter = TextPainter(
      text: TextSpan(
        text: letter,
        style: TextStyle(
          fontSize: 200,
          color: Colors.grey.withOpacity(0.3),
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset((size.width - textPainter.width) / 2, 50));

    // Draw traced path
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 8.0
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != Offset.zero && points[i + 1] != Offset.zero) {
        canvas.drawLine(points[i], points[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(_TracingPainter oldDelegate) =>
      oldDelegate.points != points;
}
