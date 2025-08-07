import 'package:sololeveling/data/models/exercise.dart';
import 'package:sololeveling/logic/user_stats_manager.dart';
import 'xp_manager.dart';
import 'user_info_manager.dart';

class ExerciseManager {
  static void completeExercise(Exercise exercise) {
    // Give XP
    XPManager.gainXP(exercise.xp);

    // Optional: Boost the relevant stat
    UserStatsManager.increaseStat(exercise.stat, 1);
  }
}