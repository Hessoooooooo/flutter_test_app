import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sololeveling/data/models/exercise_node.dart';
import 'package:sololeveling/ui/widgets/tree_node_widget.dart';
import 'package:sololeveling/logic/skill_tree_manager.dart';
import '../../data/models/skill_trees/skill_tree.dart';

class SkillTreeViewScreen extends StatefulWidget {
  final SkillTree tree;
  const SkillTreeViewScreen({Key? key, required this.tree}) : super(key: key);

  @override
  State<SkillTreeViewScreen> createState() => _SkillTreeViewScreenState();
}

class _SkillTreeViewScreenState extends State<SkillTreeViewScreen>
    with TickerProviderStateMixin {
  final double nodeSize = 36;
  final double canvasHeight = 1800;

  late SkillTreeManager manager;
  final Map<String, AnimationController> _edgeControllers = {};
  final Map<String, AnimationController> _nodeControllers = {};
  final Set<String> _animatedEdges = {};
  final Set<String> _animatedNodes = {};

  final List<_NodePlacement> nodes = [
    _NodePlacement(id: 'node_a', dx: 0.5, dy: 0.05, isSkill: false),
    _NodePlacement(id: 'node_b', dx: 0.2, dy: 0.15, isSkill: false, prereq: ['node_a']),
    _NodePlacement(id: 'node_c', dx: 0.5, dy: 0.15, isSkill: true, prereq: ['node_a']),
    _NodePlacement(id: 'node_d', dx: 0.8, dy: 0.15, isSkill: false, prereq: ['node_a']),
    _NodePlacement(id: 'node_e', dx: 0.5, dy: 0.25, isSkill: false, prereq: ['node_b', 'node_c', 'node_d']),
  ];

  late Map<String, Offset> positions;

  @override
  void initState() {
    super.initState();

    final connections = <String, List<String>>{};
    final prerequisites = <String, List<String>>{};
    for (var n in nodes) {
      prerequisites[n.id] = n.prereq;
      for (var parent in n.prereq) {
        connections.putIfAbsent(parent, () => []).add(n.id);
      }
    }

    manager = SkillTreeManager(
      connections: connections,
      prerequisites: prerequisites,
    );

    for (var entry in connections.entries) {
      for (var child in entry.value) {
        final key = '${entry.key}->$child';
        _edgeControllers[key] = AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 600),
        );
      }
    }

    for (var n in nodes) {
      _nodeControllers[n.id] = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
      );
    }

    _nodeControllers['node_a']?.value = 1.0;
    _animatedNodes.add('node_a');
    manager.addListener(_onManagerUpdate);
  }

  void _onManagerUpdate() {
    for (var entry in manager.connections.entries) {
      for (var child in entry.value) {
        final key = '${entry.key}->$child';
        final edgeCtrl = _edgeControllers[key]!;

        if (manager.isEdgeUnlocked(entry.key, child) && !_animatedEdges.contains(key)) {
          _animatedEdges.add(key);
          edgeCtrl.forward();

          edgeCtrl.addStatusListener((status) {
            if (status == AnimationStatus.completed &&
                manager.isNodeUnlocked(child) &&
                !_animatedNodes.contains(child)) {
              _animatedNodes.add(child);
              _nodeControllers[child]?.forward();
            }
          });
        }
      }
    }
    setState(() {});
  }

  @override
  void dispose() {
    manager.removeListener(_onManagerUpdate);
    _edgeControllers.values.forEach((c) => c.dispose());
    _nodeControllers.values.forEach((c) => c.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    positions = {
      for (var n in nodes) n.id: Offset(width * n.dx, canvasHeight * n.dy),
    };

    final merged = Listenable.merge([..._edgeControllers.values, ..._nodeControllers.values]);

    return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: const BackButton(color: Colors.cyanAccent),
          title: const Text("Calisthenics"),
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: AnimatedBuilder(
                animation: merged,
                builder: (_, __) => SizedBox(
                  height: canvasHeight,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      CustomPaint(
                        size: Size.infinite,
                        painter: _AnimatedPainter(
                          positions: positions,
                          connections: manager.connections,
                          edgeControllers: _edgeControllers,
                          radius: nodeSize / 2,
                        ),
                      ),
                      ...nodes.map((n) {
                        final unlocked = manager.isNodeUnlocked(n.id);
                        return Positioned(
                          left: positions[n.id]!.dx - nodeSize / 2 + (n.isSkill ? -2.0 : 0.0),
                          top: positions[n.id]!.dy - nodeSize / 2 + (n.isSkill ? -2.0 : 0.0),
                          child: TreeNodeWidget(
                            node: ExerciseNode(
                              id: n.id,
                              name: n.id.toUpperCase(),
                              description: unlocked ? 'Learn ${n.id.toUpperCase()}' : '',
                              unlocked: unlocked,
                              isSkill: n.isSkill,
                              prerequisites: [],
                            ),
                            longPressEnabled: unlocked,
                            onConfirmed: () => manager.unlockNextFrom(n.id),
                            skillLevel: n.isSkill ? 1 + (n.level ?? 0) : 1,
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
    );
  }
}

class _NodePlacement {
  final String id;
  final double dx, dy;
  final List<String> prereq;
  final bool isSkill;
  final int level;

  _NodePlacement({
    required this.id,
    required this.dx,
    required this.dy,
    this.prereq = const [],
    this.isSkill = false,
    this.level = 0,
  });
}

class _AnimatedPainter extends CustomPainter {
  final Map<String, Offset> positions;
  final Map<String, List<String>> connections;
  final Map<String, AnimationController> edgeControllers;
  final double radius;

  _AnimatedPainter({
    required this.positions,
    required this.connections,
    required this.edgeControllers,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (var from in connections.keys) {
      final fromPos = positions[from]!;
      for (var to in connections[from]!) {
        final toPos = positions[to]!;
        final angle = (toPos - fromPos).direction;

        final p1 = Offset(
          fromPos.dx + radius * cos(angle),
          fromPos.dy + radius * sin(angle),
        );
        final p2 = Offset(
          toPos.dx - radius * cos(angle),
          toPos.dy - radius * sin(angle),
        );

        final ctrl = edgeControllers['$from->$to']!;
        final mid = p1 + (p2 - p1) * ctrl.value;

        final paint = Paint()
          ..strokeWidth = 3
          ..color = Colors.cyanAccent;

        if (ctrl.value < 1.0) {
          canvas.drawLine(p1, mid, paint);
          canvas.drawLine(mid, p2, paint..color = Colors.grey);
        } else {
          canvas.drawLine(p1, p2, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _AnimatedPainter oldDelegate) => true;
}