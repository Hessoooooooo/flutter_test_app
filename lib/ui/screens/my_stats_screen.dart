import 'package:flutter/material.dart';

class MyStatsScreen extends StatefulWidget {
  const MyStatsScreen({super.key});

  @override
  State<MyStatsScreen> createState() => _MyStatsScreenState();
}

class _MyStatsScreenState extends State<MyStatsScreen> {
  // Example data source (replace with your real one later)
  final Map<String, int> userStats = {
    // 'Chest': 1,
    // 'Back': 1,
  };

  void removeStat(String statName) {
    setState(() => userStats.remove(statName));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // keep your dark look
      appBar: AppBar(
        title: const Text("My Stats", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 24),

          // Content
          Expanded(
            child: userStats.isEmpty
                ? Center(
              child: Text(
                "No stats added yet.",
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
            )
                : ListView.builder(
              itemCount: userStats.length,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemBuilder: (_, index) {
                final statName = userStats.keys.elementAt(index);
                final statValue = userStats[statName]!;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF202020),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.tealAccent),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            statName,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16),
                          ),
                        ),
                        Text(
                          '$statValue',
                          style: const TextStyle(
                              color: Colors.tealAccent, fontSize: 16),
                        ),
                        const SizedBox(width: 8),

                        // 3-dot menu (muted)
                        Theme(
                          data: Theme.of(context).copyWith(
                            splashFactory: NoSplash.splashFactory,
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                          ),
                          child: PopupMenuButton<String>(
                            icon: const Icon(Icons.more_vert,
                                color: Colors.white),
                            splashRadius: 1,
                            enableFeedback:
                            false, // mute click feedback/sound
                            onSelected: (value) {
                              if (value == 'remove') {
                                removeStat(statName);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'remove',
                                child: Text("Remove"),
                              ),
                            ],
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
    );
  }
}