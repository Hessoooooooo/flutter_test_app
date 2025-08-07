// lib/data/models/exercise.dart
class Exercise {
  final String id;
  final String name;
  final int xp;
  final String stat; // "speed", "body", etc.
  final DateTime timestamp;
  int duration;
  bool isCompleted;

  Exercise({
    required this.id,
    required this.name,
    required this.xp,
    required this.stat,
    required this.timestamp,
    required this.duration,
    required this.isCompleted,
  });
}