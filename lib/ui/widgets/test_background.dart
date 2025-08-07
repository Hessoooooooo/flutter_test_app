import 'package:flutter/material.dart';

class SmashHitVoidBackground extends StatelessWidget {
  final Widget child;
  const SmashHitVoidBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomPaint(
          painter: _GradientOnlyPainter(),
          size: MediaQuery.of(context).size,
        ),
        child,
      ],
    );
  }
}

class _GradientOnlyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final Gradient bg = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF0C172A),
        Color(0xFF152A4F),
        Color(0xFF092641),
      ],
      stops: [0, 0.8, 1],
    );
    canvas.drawRect(rect, Paint()..shader = bg.createShader(rect));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}