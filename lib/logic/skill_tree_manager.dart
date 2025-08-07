import 'package:flutter/foundation.dart';

class SkillTreeManager extends ChangeNotifier {
  final Map<String, List<String>> connections;
  final Map<String, List<String>> prerequisites;

  final Set<String> _unlockedNodes = {'node_a'};
  final Map<String, bool> _edgeUnlocked = {};

  SkillTreeManager({
    required this.connections,
    required this.prerequisites,
  }) {
    for (var entry in connections.entries) {
      for (var to in entry.value) {
        _edgeUnlocked['${entry.key}->$to'] = false;
      }
    }
  }

  Set<String> get unlockedNodes => _unlockedNodes;

  bool isNodeUnlocked(String id) => _unlockedNodes.contains(id);

  bool isEdgeUnlocked(String from, String to) =>
      _edgeUnlocked['$from->$to'] ?? false;

  void unlockNextFrom(String fromId) {
    if (!isNodeUnlocked(fromId)) return;

    final children = connections[fromId] ?? [];
    bool changed = false;

    for (final childId in children) {
      final edgeKey = '$fromId->$childId';

      // Always unlock the edge if it's not already unlocked
      if (!_edgeUnlocked[edgeKey]!) {
        _edgeUnlocked[edgeKey] = true;
        changed = true;
      }

      // If the node is already unlocked, just continue
      if (_unlockedNodes.contains(childId)) continue;

      // First parent unlocks it
      _unlockedNodes.add(childId);
      changed = true;
    }

    if (changed) notifyListeners();
  }
}