import 'dart:async';
import 'package:flutter/material.dart';
import '../../logic/quest_manager.dart';
import '../screens/quest_notification.dart';

abstract class MatrixNotification extends StatefulWidget {
  const MatrixNotification({super.key});
  String buildMessage();

  @override
  State<MatrixNotification> createState() => _MatrixNotificationState();
}

class _MatrixNotificationState extends State<MatrixNotification>
    with TickerProviderStateMixin {
  late AnimationController _lineController;
  late Animation<double> _topLineOffset;
  late Animation<double> _bottomLineOffset;
  late Animation<double> _textOpacity;

  final GlobalKey _contentKey = GlobalKey();
  double _contentHeight = 200;

  Timer? _ticker;
  Duration? _remaining;

  @override
  void initState() {
    super.initState();

    _lineController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _lineController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeIn), // Starts fading around 30% into the line animation
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final contextBox = _contentKey.currentContext?.findRenderObject();
      if (contextBox is RenderBox) {
        setState(() {
          _contentHeight = contextBox.size.height;
          _initLineAnimations();
          _lineController.forward();
        });
      }
    });

    // countdown if quest
    if (widget is QuestNotification) {
      final quest = (widget as QuestNotification).quest;
      if (quest.deadline != null) {
        _remaining = quest.deadline!.difference(DateTime.now());
        if (_remaining!.isNegative) _remaining = Duration.zero;

        _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
          if (!mounted) return;
          final diff = quest.deadline!.difference(DateTime.now());
          setState(() {
            _remaining = diff.isNegative ? Duration.zero : diff;
          });
        });
      }
    }
  }

  void _initLineAnimations() {
    final offset = _contentHeight / 2 + 12;
    _topLineOffset = Tween<double>(begin: 0, end: -offset).animate(
      CurvedAnimation(parent: _lineController, curve: Curves.easeOutCubic),
    );
    _bottomLineOffset = Tween<double>(begin: 0, end: offset).animate(
      CurvedAnimation(parent: _lineController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _lineController.dispose();
    super.dispose();
  }

  String _hhmmss(Duration d) {
    final h = d.inHours.toString().padLeft(2, '0');
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.92),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedBuilder(
              animation: _lineController,
              builder: (_, __) {
                return Stack(
                  children: [
                    Positioned(
                      top: screen.height / 2 + _topLineOffset.value,
                      left: screen.width * 0.18,
                      right: screen.width * 0.18,
                      child: _glowLine(),
                    ),
                    Positioned(
                      top: screen.height / 2 + _bottomLineOffset.value,
                      left: screen.width * 0.18,
                      right: screen.width * 0.18,
                      child: _glowLine(),
                    ),
                  ],
                );
              },
            ),
            FadeTransition(
              opacity: _textOpacity,
              child: Container(
                key: _contentKey,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                constraints: const BoxConstraints(maxWidth: 320),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          color: Colors.white,
                        ),
                        children: _buildStyledMessage(widget.buildMessage()),
                      ),
                    ),
                    if (_remaining != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        '⏳ ${_hhmmss(_remaining!)}',
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (widget is QuestNotification) {
                          final quest = (widget as QuestNotification).quest;
                          if (!QuestManager.activeQuests.any((q) => q.id == quest.id)) {
                            QuestManager.addQuest(quest, triggerNotification: false);
                          }
                        }
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.tealAccent),
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 0),
                        shape: const RoundedRectangleBorder( // 👈 make it rectangle
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glowLine() {
    return Container(
      height: 3,
      decoration: BoxDecoration(
        color: const Color(0xFFAEEEEE),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFAEEEEE).withOpacity(0.9),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
  List<InlineSpan> _buildStyledMessage(String message) {
    final xpRegex = RegExp(r'\+\d+xp');
    final matches = xpRegex.allMatches(message);

    if (matches.isEmpty) {
      return [TextSpan(text: message)];
    }

    final spans = <InlineSpan>[];
    int lastIndex = 0;

    for (final match in matches) {
      if (match.start > lastIndex) {
        spans.add(TextSpan(text: message.substring(lastIndex, match.start)));
      }

      spans.add(
        TextSpan(
          text: message.substring(match.start, match.end),
          style: const TextStyle(color: Colors.greenAccent),
        ),
      );

      lastIndex = match.end;
    }

    if (lastIndex < message.length) {
      spans.add(TextSpan(text: message.substring(lastIndex)));
    }

    return spans;
  }
}