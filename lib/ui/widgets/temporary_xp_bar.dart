import 'package:flutter/material.dart';
import '../../logic/user_info_manager.dart';
import '../../logic/xp_progress_segment.dart';

class TemporaryXPBar extends StatefulWidget {
  final int gainedXP;
  const TemporaryXPBar({super.key, required this.gainedXP});

  static void show(BuildContext context, int gainedXP) {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (_) => TemporaryXPBar(gainedXP: gainedXP),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 6), () {
      overlayEntry.remove();
    });
  }

  @override
  State<TemporaryXPBar> createState() => _TemporaryXPBarState();
}

class _TemporaryXPBarState extends State<TemporaryXPBar>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _barAnimation;

  late List<XPProgressSegment> segments;
  int currentSegmentIndex = 0;

  @override
  void initState() {
    super.initState();
    final user = UserInfoManager.currentUser;

    // Calculate the segments based on XP gain across potentially multiple levels
    final oldXP = user.currentXP - widget.gainedXP;
    final oldLevel = user.level;

    // Get maxXP for current level and following levels dynamically from XPProgressSegment
    final maxXP = user.maxXP;

    segments = XPProgressSegment.calculateSegments(
      oldXP: oldXP,
      gainedXP: widget.gainedXP,
      oldLevel: oldLevel,
      maxXP: maxXP,
    );

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (currentSegmentIndex < segments.length - 1) {
          // Show next segment animating bar for next level up
          setState(() {
            currentSegmentIndex++;
          });
          _controller.reset();
          _controller.forward();
        }
      }
    });

    _barAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = UserInfoManager.currentUser;
    final screenWidth = MediaQuery.of(context).size.width;
    final segment = segments[currentSegmentIndex];

    return Positioned(
      top: 30,
      left: 0,
      right: 0,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          color: Colors.black,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    // Show the level corresponding to current segment and user.level as the final level
                    segments.length > 1
                        ? 'Level ${segment.level} → ${user.level}'
                        : 'Level ${user.level}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Rank: ${user.rank}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Stack(
                children: [
                  Container(
                    height: 12,
                    width: screenWidth - 32,
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _barAnimation,
                    builder: (_, __) {
                      final fillWidth = (screenWidth - 32) *
                          segment.progressFraction *
                          _barAnimation.value;
                      return Stack(
                        children: [
                          Container(
                            height: 12,
                            width: fillWidth,
                            decoration: BoxDecoration(
                              color: Colors.greenAccent,
                              borderRadius: BorderRadius.circular(6),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.greenAccent,
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                )
                              ],
                            ),
                          ),
                          Positioned(
                            left: fillWidth - 8,
                            child: Container(
                              width: 8,
                              height: 12,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '+${widget.gainedXP} XP',
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}