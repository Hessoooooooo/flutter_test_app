import 'package:flutter/material.dart';
import 'package:sololeveling/logic/user_stats_manager.dart';

class BuildOverviewScreen extends StatelessWidget {
  const BuildOverviewScreen({super.key});

  String _getBuildName() {
    final stats = UserStatsManager.currentStats;
    if (stats.agility > stats.body &&
        stats.stamina > stats.body &&
        stats.speed > stats.body) {
      return "Assassin";
    } else if (stats.body > stats.agility &&
        stats.grip > stats.control &&
        stats.stamina < stats.body) {
      return "Tank";
    } else {
      return "Hybrid";
    }
  }

  String _getBuildDescription(String build) {
    switch (build) {
      case "Assassin":
        return '''
As an Assassin, you embody speed, precision, and evasion. Your high agility and sprint speed allow you to strike fast and retreat before the enemy can react. Your stamina ensures you're relentless in motion, always two steps ahead. The Assassin thrives in high-risk, high-reward scenarios — relying on swift, calculated movements and devastating precision over brute force. Your build is tailored for stealth, mobility, and lethal efficiency.
You favor lightweight training, fast-paced routines, and movement-based skill trees.
''';
      case "Tank":
        return '''
Built like a fortress, the Tank excels in endurance and sheer physical might. With higher strength, grip, and raw mass, you can outlast your opponents through unyielding resistance. Tanks are designed to absorb punishment, protect allies, and anchor every challenge head-on. Your build favors strength-based routines, heavy skill trees, and resistance-focused training.
''';
      default:
        return '''
A Hybrid is a balance between power and mobility. While not excelling in any single domain, your build is flexible, adaptable, and well-rounded. Hybrids often blend the strength of Tanks with the agility of Assassins, switching tactics based on the opponent or situation. You may not dominate in raw stats, but your versatility is unmatched 'Jack of all trades, master of none but will always be better than a master of on.
''';
    }
  }

  @override
  Widget build(BuildContext context) {
    final build = _getBuildName();
    final description = _getBuildDescription(build);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text("Build Overview", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              build,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 32),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  description,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}