import 'dart:math';

import 'package:sololeveling/data/models/stats.dart';
import 'package:sololeveling/logic/user_info_manager.dart';

class UserStatsManager {
  static UserStats currentStats = UserStats(
    body: 1,
    speed: 1,
    control: 1,
    stamina: 1,
    agility: 1,
    grip: 1,
    chest: 1,
    shoulders: 1,
    biceps: 1,
    triceps: 1,
    back: 1,
    abs: 1,
    quads: 1,
    hamstrings: 1,
    glutes: 1,
    calves: 1,
    upperBody: 1,
    lowerBody: 1,
    physique: 1,
    strength: 1,
    height: 1,
    weight: 1,
  );



  static void increaseStat(String statName, [double? baseAmount]) {
    final level = UserInfoManager.currentUser.level;
    final random = Random();

    // Exponential decay formula: gain = A * exp(-k * level)
    const double initialGain = 2.5;
    const double decayRate = 0.07;

    final double decay = initialGain * exp(-decayRate * level);
    final double gain = baseAmount ?? (decay + random.nextDouble() * 0.3); // slight variation

    final int roundedGain = gain.floor(); // hide decimals from UI

    switch (statName.toLowerCase()) {
      case 'body':
        currentStats.body += roundedGain;
        break;
      case 'speed':
        currentStats.speed += roundedGain;
        break;
      case 'control':
        currentStats.control += roundedGain;
        break;
      case 'stamina':
        currentStats.stamina += roundedGain;
        break;
      case 'agility':
        currentStats.agility += roundedGain;
        break;
      case 'grip':
        currentStats.grip += roundedGain;
        break;
      case 'chest':
        currentStats.chest += roundedGain;
        break;
      case 'shoulders':
        currentStats.shoulders += roundedGain;
        break;
      case 'biceps':
        currentStats.biceps += roundedGain;
        break;
      case 'triceps':
        currentStats.triceps += roundedGain;
        break;
      case 'back':
        currentStats.back += roundedGain;
        break;
      case 'abs':
        currentStats.abs += roundedGain;
        break;
      case 'quads':
        currentStats.quads += roundedGain;
        break;
      case 'hamstrings':
        currentStats.hamstrings += roundedGain;
        break;
      case 'glutes':
        currentStats.glutes += roundedGain;
        break;
      case 'calves':
        currentStats.calves += roundedGain;
        break;
      case 'upperbody':
        currentStats.upperBody += roundedGain;
        break;
      case 'lowerbody':
        currentStats.lowerBody += roundedGain;
        break;
      case 'physique':
        currentStats.physique += roundedGain;
        break;
      case 'strength':
        currentStats.strength += roundedGain;
      case 'height':
        currentStats.height += roundedGain;
      case 'weight':
        currentStats.weight += roundedGain;
      default:
        throw ArgumentError('Invalid stat name: $statName');
    }
  }

  static int getStat(String name) {
    switch (name.toLowerCase()) {
      case 'body':
        return currentStats.body;
      case 'speed':
        return currentStats.speed;
      case 'control':
        return currentStats.control;
      case 'stamina':
        return currentStats.stamina;
      case 'agility':
        return currentStats.agility;
      case 'grip':
        return currentStats.grip;
      case 'chest':
        return currentStats.chest;
      case 'shoulders':
        return currentStats.shoulders;
      case 'biceps':
        return currentStats.biceps;
      case 'triceps':
        return currentStats.triceps;
      case 'back':
        return currentStats.back;
      case 'abs':
        return currentStats.abs;
      case 'quads':
        return currentStats.quads;
      case 'hamstrings':
        return currentStats.hamstrings;
      case 'glutes':
        return currentStats.glutes;
      case 'calves':
        return currentStats.calves;
      case 'upperbody':
        return currentStats.upperBody;
      case 'lowerbody':
        return currentStats.lowerBody;
      case 'physique':
        return currentStats.physique;
      case 'strength':
        return currentStats.strength;
      case 'height':
        return currentStats.height;
      case 'weight':
        return currentStats.weight;
      default:
        throw ArgumentError('Invalid stat name: $name');
    }
  }

  static void setStats(UserStats stats) {
    currentStats = stats;
  }

  static Map<String, dynamic> toMap() => currentStats.toMap();

  static void fromMap(Map<String, dynamic> map) {
    currentStats = UserStats.fromMap(map);
  }
}