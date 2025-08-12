import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'dart:math' as math;
import 'package:tiwalire/learn_tab/shapes/models/shape_model.dart'; // Added math import

class ShapeCanvas extends StatefulWidget {
  final ShapeModel shape;

  const ShapeCanvas({super.key, required this.shape});

  @override
  State<ShapeCanvas> createState() => _ShapeCanvasState();
}

class _ShapeCanvasState extends State<ShapeCanvas> {
  final List<Offset> _points = [];
  Color _currentColor = Colors.black;
  double _strokeWidth = 8.0;

  void _clearCanvas() {
    setState(() => _points.clear());
  }

  void _addPoint(Offset point) {
    setState(() => _points.add(point));
  }

  Widget _buildControls() {
    // Added _buildControls method
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // Color palette
          _buildColorPalette(),
          const SizedBox(height: 16),

          // Brush size slider
          _buildBrushSlider(),
          const SizedBox(height: 16),

          // Clear button
          ElevatedButton.icon(
            icon: const Icon(Icons.cleaning_services),
            label: ImosysTextWidget(text: 'Eraze',size: 18,color: AppColors.white,),
            onPressed: _clearCanvas,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange[800],
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorPalette() {
    final colors = const [
      // Made colors list constant
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.purple,
      Colors.orange,
      Colors.brown,
      Colors.black,
      Colors.pink,
      Colors.teal,
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: colors.map((color) {
        return GestureDetector(
          onTap: () => setState(() => _currentColor = color),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: _currentColor == color
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2))],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBrushSlider() {
    return Row(
      children: [
        const Icon(Icons.brush, color: Colors.grey),
        const SizedBox(width: 12),
        Expanded(
          child: Slider(
            min: 4,
            max: 20,
            divisions: 8,
            value: _strokeWidth,
            activeColor: Colors.orange[800],
            inactiveColor: Colors.orange[200],
            label: 'Brush size',
            onChanged: (value) => setState(() => _strokeWidth = value),
          ),
        ),
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: _currentColor,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            onPanStart: (d) => _addPoint(d.localPosition),
            onPanUpdate: (d) => _addPoint(d.localPosition),
            child: CustomPaint(
              painter: _ShapePainter(
                shape: widget.shape,
                userPoints: _points,
                userColor: _currentColor,
                strokeWidth: _strokeWidth,
              ),
              size: Size.infinite,
            ),
          ),
        ),
        _buildControls(),
      ],
    );
  }
}

class _ShapePainter extends CustomPainter {
  final ShapeModel shape;
  final List<Offset> userPoints;
  final Color userColor;
  final double strokeWidth;

  const _ShapePainter({
    // Made constructor const
    required this.shape,
    required this.userPoints,
    required this.userColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final shapeSize = size.shortestSide * 0.5;

    _drawGuideShape(canvas, center, shapeSize);
    _drawUserPath(canvas);
  }

  void _drawGuideShape(Canvas canvas, Offset center, double size) {
    switch (shape.name.toLowerCase()) {
      case 'circle':
        canvas.drawCircle(
          center,
          size / 2,
          Paint()
            ..color = shape.color.withOpacity(0.15)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4,
        );
        break;
      case 'square':
        final rect = Rect.fromCenter(center: center, width: size, height: size);
        canvas.drawRect(
          rect,
          Paint()
            ..color = shape.color.withOpacity(0.15)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4,
        );
        break;
      case 'triangle':
        final path = Path()
          ..moveTo(center.dx, center.dy - size / 2)
          ..lineTo(center.dx + size / 2, center.dy + size / 2)
          ..lineTo(center.dx - size / 2, center.dy + size / 2)
          ..close();
        canvas.drawPath(
          path,
          Paint()
            ..color = shape.color.withOpacity(0.15)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4,
        );
        break;
      case 'star':
        _drawStar(canvas, center, size);
        break;
      case 'heart':
        _drawHeart(canvas, center, size);
        break;
      case 'diamond':
        _drawDiamond(canvas, center, size);
        break;
      default:
        canvas.drawCircle(
          center,
          size / 2,
          Paint()
            ..color = shape.color.withOpacity(0.15)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4,
        );
    }
  }

  void _drawStar(Canvas canvas, Offset center, double size) {
    final path = Path();
    const spikes = 5;
    final outerRadius = size / 2;
    final innerRadius = outerRadius / 2;

    final rotation = -math.pi / 2;
    final angle = math.pi / spikes;

    path.moveTo(
      center.dx + outerRadius * math.cos(rotation),
      center.dy + outerRadius * math.sin(rotation),
    );

    for (var i = 1; i <= spikes * 2; i++) {
      final radius = i % 2 == 0 ? outerRadius : innerRadius;
      final x = center.dx + radius * math.cos(rotation + angle * i);
      final y = center.dy + radius * math.sin(rotation + angle * i);
      path.lineTo(x, y);
    }

    path.close();
    canvas.drawPath(
      path,
      Paint()
        ..color = shape.color.withOpacity(0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
  }

  void _drawHeart(Canvas canvas, Offset center, double size) {
    final path = Path();
    final width = size;
    final height = size;

    path.moveTo(center.dx, center.dy + height * 0.35);
    path.cubicTo(
      center.dx - width * 0.45,
      center.dy + height * 0.2,
      center.dx - width * 0.5,
      center.dy - height * 0.1,
      center.dx,
      center.dy - height * 0.2,
    );
    path.cubicTo(
      center.dx + width * 0.5,
      center.dy - height * 0.1,
      center.dx + width * 0.45,
      center.dy + height * 0.2,
      center.dx,
      center.dy + height * 0.35,
    );

    canvas.drawPath(
      path,
      Paint()
        ..color = shape.color.withOpacity(0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
  }

  void _drawDiamond(Canvas canvas, Offset center, double size) {
    final path = Path()
      ..moveTo(center.dx, center.dy - size / 2)
      ..lineTo(center.dx + size / 2, center.dy)
      ..lineTo(center.dx, center.dy + size / 2)
      ..lineTo(center.dx - size / 2, center.dy)
      ..close();

    canvas.drawPath(
      path,
      Paint()
        ..color = shape.color.withOpacity(0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
  }

  void _drawUserPath(Canvas canvas) {
    if (userPoints.isEmpty) return;

    final path = Path()..moveTo(userPoints[0].dx, userPoints[0].dy);
    for (var i = 1; i < userPoints.length; i++) {
      path.lineTo(userPoints[i].dx, userPoints[i].dy);
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = userColor
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
