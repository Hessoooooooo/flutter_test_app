import 'dart:async';
import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:sololeveling/data/models/quest.dart';
import 'package:sololeveling/logic/xp_manager.dart';
import 'package:sololeveling/logic/log_manager.dart';

import '../ui/widgets/temporary_xp_bar.dart';

class QuestManager {
  static final List<Quest> _quests = [];
  static void Function(Quest)? onNewQuest;
  static final Duration _decayDuration = const Duration(hours: 24);
  static Timer? _decayTimer;

  static List<Quest> get allQuests => List.unmodifiable(_quests);
  static List<Quest> get activeQuests => _quests.where((q) => !q.completed).toList();
  static List<Quest> get completedQuests => _quests.where((q) => q.completed).toList();

  static void startDecayWatcher() {
    _decayTimer?.cancel();
    _decayTimer = Timer.periodic(const Duration(minutes: 1), (Timer timer) {
      final now = DateTime.now();
      final expiredQuests = _quests.where((q) =>
      !q.completed &&
          q.deadline != null &&
          q.deadline!.isBefore(now)).toList();

      for (var quest in expiredQuests) {
        _quests.remove(quest);
        XPManager.applyXPDecay();
        LogManager.addLog(quest.title, 'Expired');
      }
    });
  }

  static void addQuest(Quest quest, {bool triggerNotification = true}) {
    final deadline = quest.deadline ?? quest.createdAt.add(_decayDuration);
    final finalQuest = quest.copyWith(deadline: deadline);
    _quests.add(finalQuest);
    if (triggerNotification && onNewQuest != null) {
      onNewQuest!(finalQuest);
    }
  }

  static void completeQuest(String questId, BuildContext context) {
    final index = _quests.indexWhere((q) => q.id == questId);
    if (index == -1) return;

    final quest = _quests[index];
    if (!quest.completed) {
      XPManager.gainXP(quest.xpReward, context: context);
      _quests[index] = quest.copyWith(completed: true);
      LogManager.addLog(quest.title, 'Completed');

      // Show XP bar
      TemporaryXPBar.show(context, quest.xpReward);
    }
  }

  static void removeQuest(String questId) {
    _quests.removeWhere((q) => q.id == questId);
  }

  /// *NEW: Update quest*
  static void updateQuest(Quest updatedQuest) {
    final index = _quests.indexWhere((q) => q.id == updatedQuest.id);
    if (index != -1) {
      _quests[index] = updatedQuest;
    }
  }

  static Quest? getQuestById(String id) {
    return _quests.firstWhereOrNull((q) => q.id == id);
  }
}