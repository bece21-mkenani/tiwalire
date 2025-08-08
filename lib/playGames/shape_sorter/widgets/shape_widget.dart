// shape_widget.dart
import 'package:flutter/material.dart';
import 'package:tiwalire/playGames/shape_sorter/models/shape_model.dart';
import 'dart:math';


class ShapeWidget extends StatelessWidget {
  final ShapeData shapeData;
  final double size;
  final bool isTarget;
  
  const ShapeWidget({
    super.key, 
    required this.shapeData, 
    this.size = 60,
    this.isTarget = false
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: isTarget
          ? BoxDecoration(
              border: Border.all(color: Colors.orange[800]!, width: 3),
              borderRadius: BorderRadius.circular(16),
            )
          : null,
      padding: const EdgeInsets.all(8),
      child: CustomPaint(
        size: Size(size, size),
        painter: ShapePainter(shapeType: shapeData.shape, color: shapeData.color),
      ),
    );
  }
}

class ShapePainter extends CustomPainter {
  final ShapeType shapeType;
  final Color color;
  
  const ShapePainter({required this.shapeType, required this.color});
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final center = Offset(size.width/2, size.height/2);
    
    switch (shapeType) {
      case ShapeType.circle:
        canvas.drawCircle(center, size.width/2, paint);
        break;
        
      case ShapeType.square:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: center, width: size.width, height: size.height),
            const Radius.circular(12)
          ),
          paint
        );
        break;
        
      case ShapeType.triangle:
        final path = Path()
          ..moveTo(center.dx, center.dy - size.height/2)
          ..lineTo(center.dx + size.width/2, center.dy + size.height/2)
          ..lineTo(center.dx - size.width/2, center.dy + size.height/2)
          ..close();
        canvas.drawPath(path, paint);
        break;
        
      case ShapeType.star:
        _drawStar(canvas, center, size.width/2, paint);
        break;
        
      case ShapeType.heart:
        _drawHeart(canvas, center, size.width/2, paint);
        break;
        
      case ShapeType.diamond:
        final path = Path()
          ..moveTo(center.dx, center.dy - size.height/2)
          ..lineTo(center.dx + size.width/2, center.dy)
          ..lineTo(center.dx, center.dy + size.height/2)
          ..lineTo(center.dx - size.width/2, center.dy)
          ..close();
        canvas.drawPath(path, paint);
        break;
    }
  }
  
  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    const double starPoints = 5;
    final path = Path();
    double rotation = -pi / 2;
    double angleStep = pi * 2 / starPoints;
    
    for (int i = 0; i < starPoints; i++) {
      double outerAngle = i * angleStep + rotation;
      double innerAngle = outerAngle + angleStep / 2;
      
      path.lineTo(
        center.dx + cos(outerAngle) * radius,
        center.dy + sin(outerAngle) * radius,
      );
      
      path.lineTo(
        center.dx + cos(innerAngle) * (radius * 0.4),
        center.dy + sin(innerAngle) * (radius * 0.4),
      );
    }
    path.close();
    canvas.drawPath(path, paint);
  }
  
  void _drawHeart(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    path.moveTo(center.dx, center.dy + size);
    
    path.cubicTo(
      center.dx - size, center.dy + size,
      center.dx - size, center.dy,
      center.dx, center.dy - size,
    );
    
    path.cubicTo(
      center.dx + size, center.dy,
      center.dx + size, center.dy + size,
      center.dx, center.dy + size,
    );
    
    path.close();
    canvas.drawPath(path, paint);
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}