class Quest {
  final String id;
  final String title;
  final String description;
  final int xpReward;
  final bool completed;
  final DateTime? deadline;
  final DateTime createdAt;
  final bool isMatrix;

  Quest({
    required this.id,
    required this.title,
    required this.description,
    required this.xpReward,
    this.completed = false,
    this.deadline,
    DateTime? createdAt,
    this.isMatrix = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Quest copyWith({
    String? id,
    String? title,
    String? description,
    int? xpReward,
    bool? completed,
    DateTime? deadline,
    DateTime? createdAt,
    bool? isMatrix,
  }) {
    return Quest(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      xpReward: xpReward ?? this.xpReward,
      completed: completed ?? this.completed,
      deadline: deadline ?? this.deadline,
      createdAt: createdAt ?? this.createdAt,
      isMatrix: isMatrix ?? this.isMatrix,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'xpReward': xpReward,
      'completed': completed,
      'deadline': deadline?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'isMatrix': isMatrix,
    };
  }

  factory Quest.fromMap(Map<String, dynamic> map) {
    return Quest(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      xpReward: map['xpReward'],
      completed: map['completed'] ?? false,
      deadline: map['deadline'] != null ? DateTime.parse(map['deadline']) : null,
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
      isMatrix: map['isMatrix'] ?? false,
    );
  }
}