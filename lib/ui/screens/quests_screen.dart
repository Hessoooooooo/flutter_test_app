import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sololeveling/logic/quest_manager.dart';
import '../widgets/temporary_xp_bar.dart';

class QuestsScreen extends StatefulWidget {
  const QuestsScreen({super.key});

  @override
  State<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends State<QuestsScreen> with TickerProviderStateMixin {
  String? expandedQuestId;
  Timer? _ticker;
  bool showMenu = false;
  String selectedType = 'My Quests';

  final questTypes = [
    'My Quests',
    'All Quests',
    'LTM Quests',
    'Challenges',
    'Exercises',
  ];

  @override
  void initState() {
    super.initState();
    QuestManager.startDecayWatcher();
    _ticker = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _toggleExpand(String id) {
    setState(() {
      expandedQuestId = expandedQuestId == id ? null : id;
    });
  }

  String _format(Duration d) {
    if (d.isNegative) return 'Expired';
    final h = d.inHours.toString().padLeft(2, '0');
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final quests = QuestManager.activeQuests;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text("Quests", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                width: showMenu ? MediaQuery.of(context).size.width * 0.33 : 36,
                margin: const EdgeInsets.only(bottom: 60),
                color: Colors.cyan.withOpacity(0.1),
                child: Stack(
                  children: [
                    if (showMenu)
                      Positioned.fill(
                        child: ClipRect(
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: ClipRect(
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                width: showMenu ? MediaQuery.of(context).size.width * 0.33 : 0,
                                curve: Curves.easeOut,
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 64, left: 12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: questTypes.map(_buildMenuItem).toList(),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      top: 20,
                      left: 8,
                      child: GestureDetector(
                        onTap: () {
                          Feedback.forTap(context);
                          setState(() => showMenu = !showMenu);
                        },
                        child: const Icon(Icons.menu, color: Colors.cyanAccent, size: 28),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: quests.length,
                  padding: const EdgeInsets.only(bottom: 80),
                  itemBuilder: (_, i) {
                    final q = quests[i];
                    final expanded = expandedQuestId == q.id;
                    final now = DateTime.now();
                    final left = q.deadline?.difference(now);
                    final isCritical = (left != null && left.inSeconds > 0 && left.inHours < 1);
                    final color = (left == null || left.isNegative)
                        ? Colors.redAccent
                        : (isCritical ? Colors.redAccent : Colors.white70);

                    return InkWell(
                      onTap: () => _toggleExpand(q.id),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.transparent, // Set transparent here
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.cyan), // cyan border for container
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        q.description,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (q.description.trim().toLowerCase() != q.title.trim().toLowerCase())
                                        Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Text(
                                            q.title,
                                            style: const TextStyle(color: Colors.white70),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    '+${q.xpReward} XP',
                                    style: const TextStyle(
                                      color: Colors.greenAccent,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            if (left != null)
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  left.isNegative ? 'Expired' : 'Time left: ${_format(left)}',
                                  style: TextStyle(color: color, fontSize: 12),
                                ),
                              ),
                            AnimatedSize(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: expanded
                                    ? Padding(
                                  padding: const EdgeInsets.only(top: 12),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                    children: [
                                      OutlinedButton(
                                        onPressed: () {
                                          QuestManager.completeQuest(q.id, context);
                                          setState(() {});
                                        },
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: Colors.white,
                                          backgroundColor: Colors.transparent,
                                          side: const BorderSide(color: Colors.cyan),
                                        ),
                                        child: const Text("Done"),
                                      ),
                                      OutlinedButton(
                                        onPressed: q.isMatrix == true
                                            ? null
                                            : () {
                                          QuestManager.removeQuest(q.id);
                                          setState(() {});
                                        },
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: Colors.white,
                                          backgroundColor: Colors.transparent,
                                          side: BorderSide(
                                            color: q.isMatrix == true
                                                ? Colors.grey
                                                : Colors.cyan,
                                          ),
                                        ),
                                        child: const Text("Remove"),
                                      ),
                                    ],
                                  ),
                                )
                                    : const SizedBox.shrink(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}