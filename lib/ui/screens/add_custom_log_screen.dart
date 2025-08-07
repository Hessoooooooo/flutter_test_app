import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../logic/log_manager.dart';
import '../../data/models/log_entry.dart';
import '../../logic/xp_manager.dart';
import '../widgets/temporary_xp_bar.dart';

class AddCustomLogScreen extends StatefulWidget {
  const AddCustomLogScreen({super.key});

  @override
  State<AddCustomLogScreen> createState() => _AddCustomLogScreenState();
}

class _AddCustomLogScreenState extends State<AddCustomLogScreen> {
  final _formKey = GlobalKey<FormState>();
  final _activityController = TextEditingController();
  final _durationController = TextEditingController();
  String _selectedIntensity = 'Medium';

  final List<String> _intensities = ['Low', 'Medium', 'High'];

  void _submitLog() {
    if (_formKey.currentState!.validate()) {
      final durationMinutes = int.tryParse(_durationController.text.trim()) ?? 0;
      final xp = XPManager.calculateXPFromCustomLog(
        minutes: durationMinutes,
        intensity: _selectedIntensity,
      );

      final log = LogEntry(
        entryName: _activityController.text.trim(),
        timestamp: DateTime.now(),
        status: 'Completed',
        durationMinutes: durationMinutes,
        intensity: _selectedIntensity,
      );

      LogManager.addCustomLog(log);

      // Only call gainXP with context, it will show the XP bar properly
      XPManager.gainXP(xp, context: context);

      // Remove this line:
      // TemporaryXPBar.show(context, xp);

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
          title: const Text('Add Custom Log'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const Text('Description', style: TextStyle(color: Colors.tealAccent)),
                TextFormField(
                  controller: _activityController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Describe your workout',
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Enter activity' : null,
                ),
                const SizedBox(height: 16),
                const Text('Duration (minutes)', style: TextStyle(color: Colors.tealAccent)),
                TextFormField(
                  controller: _durationController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'e.g. 30',
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Enter duration' : null,
                ),
                const SizedBox(height: 16),
                const Text('Intensity', style: TextStyle(color: Colors.tealAccent)),
                DropdownButtonFormField<String>(
                  value: _selectedIntensity,
                  dropdownColor: Colors.grey[900],
                  style: const TextStyle(color: Colors.white),
                  items: _intensities
                      .map((level) => DropdownMenuItem(value: level, child: Text(level)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedIntensity = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submitLog,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.tealAccent),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: const Text('Save Log'),
                ),
              ],
            ),
          ),
        ),
    );
  }
}