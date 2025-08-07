class LogEntry {
  final String entryName;
  final DateTime timestamp;
  final String status;
  final int? durationMinutes;
  final String? intensity;

  LogEntry({
    required this.entryName,
    required this.timestamp,
    required this.status,
    this.durationMinutes,
    this.intensity,
  });

  Map<String, dynamic> toMap() {
    return {
      'entryName': entryName,
      'timestamp': timestamp.toIso8601String(),
      'status': status,
      'durationMinutes': durationMinutes,
      'intensity': intensity,
    };
  }

  factory LogEntry.fromMap(Map<String, dynamic> map) {
    return LogEntry(
      entryName: map['entryName'],
      timestamp: DateTime.parse(map['timestamp']),
      status: map['status'],
      durationMinutes: map['durationMinutes'],
      intensity: map['intensity'],
    );
  }

  int get derivedXP {
    int duration = durationMinutes ?? 0;
    switch (intensity?.toLowerCase()) {
      case 'high':
        return duration * 3;
      case 'medium':
        return duration * 2;
      case 'low':
      default:
        return duration;
    }
  }
}