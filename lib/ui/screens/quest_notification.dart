import 'package:flutter/material.dart';
import 'package:sololeveling/data/models/quest.dart';
import 'matrix_notification.dart';

class QuestNotification extends MatrixNotification {
  final Quest quest;

  const QuestNotification({super.key, required this.quest});

  @override
  String buildMessage() {
    return "🧬 New Quest\n\n${quest.description}\n\n+${quest.xpReward}xp";
  }
}