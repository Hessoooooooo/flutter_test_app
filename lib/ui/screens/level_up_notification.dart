import 'package:flutter/material.dart';
import 'matrix_notification.dart';

class LevelUpNotification extends MatrixNotification {
  const LevelUpNotification({super.key});

  @override
  String buildMessage() {
    return "Level Up!";
  }
}