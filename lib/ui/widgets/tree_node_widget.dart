// lib/ui/widgets/tree_node_widget.dart

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sololeveling/data/models/exercise_node.dart';

typedef OnConfirmed = void Function();

class TreeNodeWidget extends StatefulWidget {
  final ExerciseNode node;
  final bool longPressEnabled;
  final OnConfirmed onConfirmed;
  final int skillLevel; // 1–6

  const TreeNodeWidget({
    Key? key,
    required this.node,
    required this.onConfirmed,
    this.longPressEnabled = true,
    this.skillLevel = 1,
  }) : super(key: key);

  @override
  _TreeNodeWidgetState createState() => _TreeNodeWidgetState();
}

class _TreeNodeWidgetState extends State<TreeNodeWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ringController;
  static const ringColors = [
    Colors.white,
    Colors.green,
    Colors.blueAccent,
    Colors.purple,
    Colors.amber,
    Colors.redAccent,
  ];

  @override
  void initState() {
    super.initState();
    _ringController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onConfirmed();
      }
    });
  }

  @override
  void dispose() {
    _ringController.dispose();
    super.dispose();
  }

  void _onLongStart(LongPressStartDetails _) {
    if (widget.node.unlocked && widget.longPressEnabled) {
      _ringController.forward(from: 0.0);
    }
  }

  void _onLongEnd(LongPressEndDetails _) {
    if (_ringController.isAnimating) {
      _ringController.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double baseSize = widget.node.isSkill ? 42 : 36;
    final Color fillColor =
    widget.node.unlocked ? Colors.blueAccent : Colors.grey[800]!;
    final Color borderColor =
    widget.node.unlocked ? Colors.cyanAccent : Colors.grey;

    return GestureDetector(
      onLongPressStart: _onLongStart,
      onLongPressEnd: _onLongEnd,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(baseSize + 24, baseSize + 24),
            painter: _RingPainter(
              progress: _ringController,
              color: ringColors[widget.skillLevel - 1],
              isSkill: widget.node.isSkill,
              outerRadius: baseSize / 2,
              strokeWidth: 6,
            ),
            child: Transform.rotate(
              angle: widget.node.isSkill ? pi / 4 : 0,
              child: Container(
                width: baseSize,
                height: baseSize,
                decoration: BoxDecoration(
                  color: fillColor,
                  shape: BoxShape.rectangle,
                  border: Border.all(color: borderColor, width: 2),
                  borderRadius: widget.node.isSkill
                      ? null
                      : BorderRadius.circular(baseSize / 2),
                ),
              ),
            ),
          ),
          if (widget.node.unlocked)
            Positioned.fill(
              child: Align(
                alignment: Alignment.center,
                child: GestureDetector(
                  onLongPressStart: _onLongStart,
                  onLongPressEnd: _onLongEnd,
                  child: Icon(Icons.fingerprint,
                      size: baseSize * 0.6, color: Colors.white70),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final Animation<double> progress;
  final Color color;
  final bool isSkill;
  final double outerRadius;
  final double strokeWidth;

  _RingPainter({
    required this.progress,
    required this.color,
    required this.isSkill,
    required this.outerRadius,
    required this.strokeWidth,
  }) : super(repaint: progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    if (isSkill) {
      canvas.save();
      canvas.translate(size.width / 2, size.height / 2);
      canvas.rotate(pi / 4);

      final radius = outerRadius;
      final path = Path()
        ..addRect(Rect.fromCenter(center: Offset.zero, width: 2 * radius, height: 2 * radius));

      final metrics = path.computeMetrics().toList();
      if (metrics.isNotEmpty) {
        final metric = metrics.first;
        final length = metric.length;
        if (length > 0) {
          final safeProgress = progress.value.clamp(0.0, 1.0);
          final animPath = metric.extractPath(0, length * safeProgress);
          canvas.drawPath(animPath, paint);
        }
      }
      canvas.restore();
    }
    else {
      final center = Offset(size.width / 2, size.height / 2);
      final rect = Rect.fromCircle(center: center, radius: outerRadius);
      canvas.drawArc(
        rect,
        -pi / 2,
        2 * pi * progress.value.clamp(0.0, 1.0),
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.progress != progress || old.color != color;
}