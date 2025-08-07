import 'package:sololeveling/data/models/log_entry.dart';

class LogManager {
  static final List<LogEntry> _logs = [];

  static List<LogEntry> get allLogs => List.unmodifiable(_logs);

  static void addLog(String questName, String status) {
    _logs.add(LogEntry(
      entryName: questName,
      status: status,
      timestamp: DateTime.now(),
    ));
  }
  static void addCustomLog(LogEntry entry) {
    _logs.add(entry);
  }

  static void clearLogs() {
    _logs.clear();
  }

  // ✅ Add this method so the UI can fetch logs
  static List<LogEntry> getLogs() {
    return List.unmodifiable(_logs);
  }


}