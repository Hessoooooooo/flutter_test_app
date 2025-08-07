import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sololeveling/data/models/log_entry.dart';
import 'package:sololeveling/logic/log_manager.dart';
import 'package:sololeveling/ui/screens/add_custom_log_screen.dart';
import 'package:sololeveling/ui/widgets/test_background.dart'; // Import background

class LogScreen extends StatelessWidget {
  const LogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final logs = LogManager.getLogs().reversed.toList();
    final formatter = DateFormat('yyyy-MM-dd – HH:mm');

    return Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Workouts',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AddCustomLogScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.cyanAccent),
                  ),
                  child: const Text('Add Custom Workout'),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: logs.isEmpty
                      ? const Center(
                    child: Text(
                      'No workouts yet.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  )
                      : ListView.separated(
                    itemCount: logs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, index) {
                      final log = logs[index];
                      final xp = log.derivedXP ?? 0;

                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF101010),
                          border: Border.all(color: Colors.cyanAccent),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.cyanAccent.withOpacity(0.3),
                              blurRadius: 6,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              log.entryName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              formatter.format(log.timestamp),
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Status: ${log.status}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            if (xp > 0) ...[
                              const SizedBox(height: 4),
                              Text(
                                '+$xp XP',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.cyanAccent,
                                ),
                              ),
                            ]
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
    );
  }
}