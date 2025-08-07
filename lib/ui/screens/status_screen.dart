import 'package:flutter/material.dart';
import 'package:sololeveling/logic/user_info_manager.dart';
import 'package:sololeveling/logic/user_stats_manager.dart';
import 'package:sololeveling/ui/widgets/test_background.dart';
import 'build_overview.dart';
import 'my_stats_screen.dart';

const Color primaryBlue = Color(0xFF4FC3F7); // Matching background blue

class StatTile extends StatelessWidget {
  final String label;
  final int value;
  const StatTile({super.key, required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Column(
        children: [
          Text(label,
              style: const TextStyle(
                  color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(value.toString(),
              style: const TextStyle(
                  color: primaryBlue, fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final currentXP = UserInfoManager.currentUser.currentXP.toDouble();
    final maxXP = UserInfoManager.currentUser.maxXP.toDouble();
    final xpRatio = currentXP / maxXP;

    return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("Stats", style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Column(
          children: [
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Hussien',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                  Text('Assassin',
                      style: TextStyle(
                          color: primaryBlue,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 60),
            Column(
              children: [
                Container(
                  width: 300,
                  height: 425,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: primaryBlue, width: 2),
                    boxShadow: [
                      BoxShadow(
                          color: primaryBlue.withOpacity(0),
                          blurRadius: 10,
                          spreadRadius: 2),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Level ${UserInfoManager.currentUser.level}',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold)),
                            Text('Rank ${UserInfoManager.currentUser.rank}',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 12,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade800,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: TweenAnimationBuilder<double>(
                                tween: Tween<double>(begin: 0, end: xpRatio),
                                duration: const Duration(milliseconds: 600),
                                curve: Curves.easeOutCubic,
                                builder: (context, value, _) {
                                  return FractionallySizedBox(
                                    alignment: Alignment.centerLeft,
                                    widthFactor: value,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: primaryBlue,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('${currentXP.toInt()} / ${maxXP.toInt()} XP',
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 40),
                        Center(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 40),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    StatTile(label: 'BODY', value: UserStatsManager.currentStats.body),
                                    StatTile(label: 'SPD', value: UserStatsManager.currentStats.speed),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 40),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    StatTile(label: 'CTRL', value: UserStatsManager.currentStats.control),
                                    StatTile(label: 'STA', value: UserStatsManager.currentStats.stamina),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 40),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    StatTile(label: 'AGI', value: UserStatsManager.currentStats.agility),
                                    StatTile(label: 'GRP', value: UserStatsManager.currentStats.grip),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 45),
                              Text(
                                '${(maxXP - currentXP).toInt()} XP to Level ${UserInfoManager.currentUser.level + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 300,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const MyStatsScreen()));
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: primaryBlue, width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      "More Stats",
                      style: TextStyle(color: Colors.white, fontSize: 18), // 👈 changed to white
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 300,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const BuildOverviewScreen()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: primaryBlue, width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      "Build Overview",
                      style: TextStyle(color: Colors.white, fontSize: 18), // 👈 changed to white
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
          ],
        ),
    );
  }
}