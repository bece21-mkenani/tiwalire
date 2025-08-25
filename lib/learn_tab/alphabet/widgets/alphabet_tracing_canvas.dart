import 'package:flutter/material.dart';

class AlphabetTracingCanvas extends StatefulWidget {
  final String letter;
  const AlphabetTracingCanvas({super.key, required this.letter});

  @override
  AlphabetTracingCanvasState createState() => AlphabetTracingCanvasState();
}

class AlphabetTracingCanvasState extends State<AlphabetTracingCanvas> {
  final List<Offset> _points = [];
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
    final textPainter = TextPainter(
      text: TextSpan(
        text: letter,
        style: TextStyle(
          fontSize: 200,
          color: Colors.grey.withOpacity(0.3),
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        (size.height - textPainter.height) / 2,
      ),
    );

    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 12.0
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
