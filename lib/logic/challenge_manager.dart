import 'package:sololeveling/data/models/challenge.dart';
import 'package:sololeveling/logic/user_info_manager.dart';
import 'package:sololeveling/logic/user_stats_manager.dart';
import 'package:sololeveling/logic/xp_manager.dart';
import 'package:collection/collection.dart';

class ChallengeManager {
  static final List<Challenge> _challenges = [];

  static List<Challenge> get allChallenges => _challenges;

  static void addChallenge(Challenge challenge) {
    _challenges.add(challenge);
  }

  static void completeChallenge(String challengeId) {
    final index = _challenges.indexWhere((c) => c.id == challengeId);
    if (index == -1) return;

    final challenge = _challenges[index];

    if (!challenge.completed) {
      XPManager.gainXP(challenge.xpReward);

      // Boost all relevant stats
      for (var stat in challenge.stats) {
        UserStatsManager.increaseStat(stat, 1);
      }

      _challenges[index] = challenge.copyWith(completed: true);
    }
  }

  static Challenge? getChallengeById(String id) {
    return _challenges.firstWhereOrNull((c) => c.id == id);
  }
}