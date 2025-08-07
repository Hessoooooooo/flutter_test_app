import 'package:flutter/cupertino.dart';
import '../ui/screens/level_up_notification.dart';
import '../ui/widgets/temporary_xp_bar.dart';
import 'user_info_manager.dart';
import '../data/models/quest.dart';
import 'quest_manager.dart';

class XPManager {
  /// Standard usage (no UI)
  static void gainXP(int amount, {BuildContext? context, bool showBar = true}) {
    final user = UserInfoManager.currentUser;

    final oldLevel = user.level;
    final oldXP = user.currentXP;

    user.currentXP += amount;
    user.totalXP += amount;

    bool leveledUp = false;
    while (user.currentXP >= user.maxXP) {
      user.currentXP -= user.maxXP;
      user.level++;
      user.maxXP = (user.maxXP * 1.2).toInt();
      leveledUp = true;
    }

    if (context != null && context.mounted && showBar) {
      TemporaryXPBar.show(context, amount);
      if (leveledUp) {
        Future.delayed(const Duration(milliseconds: 800), () {
          Navigator.of(context).push(
            PageRouteBuilder(
              opaque: false,
              pageBuilder: (_, __, ___) => const LevelUpNotification(),
            ),
          );
        });
      }
    }
  }
  static List<XPProgressSegment> calculateXPProgressSegments({
    required int oldXP,
    required int amount,
    required int startLevel,
    required int maxXPAtStart,
  }) {
    List<XPProgressSegment> segments = [];
    int xpLeft = amount;
    int currentXP = oldXP;
    int currentMax = maxXPAtStart;

    while (xpLeft > 0) {
      int xpToLevelUp = currentMax - currentXP;
      if (xpLeft >= xpToLevelUp) {
        segments.add(XPProgressSegment(
          startXP: currentXP,
          maxXP: currentMax,
          endXP: currentMax,
        ));
        xpLeft -= xpToLevelUp;
        currentXP = 0;
        currentMax = (currentMax * 1.2).toInt();
      } else {
        segments.add(XPProgressSegment(
          startXP: currentXP,
          maxXP: currentMax,
          endXP: currentXP + xpLeft,
        ));
        xpLeft = 0;
      }
    }

    return segments;
  }

  static void _applyXP(int amount, BuildContext? context, bool showBar) {
    var user = UserInfoManager.currentUser;
    user.currentXP += amount;
    user.totalXP += amount;

    bool leveledUp = false;
    while (user.currentXP >= user.maxXP) {
      user.currentXP -= user.maxXP;
      user.level++;
      user.maxXP = (user.maxXP * 1.2).toInt();
      leveledUp = true;
    }

    if (context != null && context.mounted && showBar) {
      TemporaryXPBar.show(context, amount);
      if (leveledUp) {
        Future.delayed(const Duration(milliseconds: 800), () {
          Navigator.of(context).push(
            PageRouteBuilder(
              opaque: false,
              pageBuilder: (_, __, ___) => const LevelUpNotification(),
            ),
          );
        });
      }
    }
  }

  static void loseXP(int amount) {
    var user = UserInfoManager.currentUser;
    user.currentXP -= amount;
    if (user.currentXP < 0) user.currentXP = 0;
  }

  /// Call this periodically or on app start
  static void applyXPDecay() {
    final now = DateTime.now();

    for (final quest in QuestManager.allQuests) {
      if (!quest.completed &&
          quest.deadline != null &&
          now.isAfter(quest.deadline!)) {
        final decayAmount = (quest.xpReward * 0.5).round();
        loseXP(decayAmount);
        final failedQuest = quest.copyWith(completed: true);
        QuestManager.updateQuest(failedQuest);
      }
    }
  }

  static int calculateXPFromCustomLog({
    required int minutes,
    required String intensity,
  }) {
    double multiplier;

    switch (intensity.toLowerCase()) {
      case 'high':
        multiplier = 2.0;
        break;
      case 'medium':
        multiplier = 1.5;
        break;
      case 'low':
      default:
        multiplier = 1.0;
    }

    return (minutes * multiplier).round();
  }

  static void _updateRank(user) {
    // Rank logic placeholder
  }
}
class XPProgressSegment {
  final int startXP;
  final int maxXP;
  final int endXP;

  XPProgressSegment({
    required this.startXP,
    required this.maxXP,
    required this.endXP,
  });
}