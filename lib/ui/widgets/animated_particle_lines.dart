import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedParticleLines extends StatefulWidget {
  const AnimatedParticleLines({super.key});

  @override
  State<AnimatedParticleLines> createState() => _AnimatedParticleLinesState();
}

class _AnimatedParticleLinesState extends State<AnimatedParticleLines>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_ParticleShape> _shapes = [];
  final int maxShapes = 200;
  final Random random = Random();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..addListener(() {
      for (final shape in _shapes) {
        shape.dx += shape.dxSpeed;
        shape.dy += shape.dySpeed;
      }

      _shapes.removeWhere((s) =>
      s.dx < -0.2 || s.dx > 1.2 || s.dy < -0.2 || s.dy > 1.2);

      setState(() {});
    });

    _controller.repeat();

    Timer.periodic(const Duration(milliseconds: 666), (_) {
      if (_shapes.length < maxShapes) {
        for (int i = 0; i < 10; i++) {
          final angle = random.nextDouble() * 2 * pi;
          final radius = 0.1 + 0.1 * random.nextDouble();
          final dx = 0.5 + radius * cos(angle);
          final dy = 0.5 + radius * sin(angle);
          final dxSpeed = 0.0035 * (dx - 0.5);
          final dySpeed = 0.0035 * (dy - 0.5);

          _shapes.add(_ParticleShape(
            dx: dx,
            dy: dy,
            dxSpeed: dxSpeed,
            dySpeed: dySpeed,
            angle: angle,
            baseSize: 2.5 + random.nextDouble() * 2.5,
            type: ShapeType.values[random.nextInt(ShapeType.values.length)],
            color: [Colors.cyan, Colors.pinkAccent, Colors.blueAccent][random.nextInt(3)].withOpacity(0.7),
          ));
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ParticleShapePainter(_shapes),
      child: Container(),
    );
  }
}

enum ShapeType { line, circle, rect }

class _ParticleShape {
  double dx;
  double dy;
  double dxSpeed;
  double dySpeed;
  double angle;
  double baseSize;
  ShapeType type;
  Color color;

  _ParticleShape({
    required this.dx,
    required this.dy,
    required this.dxSpeed,
    required this.dySpeed,
    required this.angle,
    required this.baseSize,
    required this.type,
    required this.color,
  });
}

class _ParticleShapePainter extends CustomPainter {
  final List<_ParticleShape> shapes;
  _ParticleShapePainter(this.shapes);

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in shapes) {
      final x = s.dx * size.width;
      final y = s.dy * size.height;
      final center = Offset(size.width / 2, size.height / 2);
      final distance = (Offset(x, y) - center).distance;
      final scale = 0.5 + distance / (size.width / 1.5);
      final paint = Paint()
        ..color = s.color
        ..strokeWidth = 1.2;

      switch (s.type) {
        case ShapeType.line:
          final end = Offset(
            x + cos(s.angle) * s.baseSize * scale,
            y + sin(s.angle) * s.baseSize * scale,
          );
          canvas.drawLine(Offset(x, y), end, paint);
          break;
        case ShapeType.circle:
          canvas.drawCircle(Offset(x, y), s.baseSize * scale * 0.5, paint);
          break;
        case ShapeType.rect:
          final sizeRect = s.baseSize * scale;
          canvas.drawRect(
              Rect.fromCenter(
                  center: Offset(x, y),
                  width: sizeRect,
                  height: sizeRect * 0.6),
              paint);
          break;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}