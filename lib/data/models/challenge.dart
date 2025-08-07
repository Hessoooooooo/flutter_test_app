class Challenge {
  final String id;
  final String title;
  final String description;
  final List<String> requiredExercises; // IDs of exercises
  final List<String> stats; // Stats this challenge improves
  final int xpReward;
  final bool completed;

  Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.requiredExercises,
    required this.stats,
    required this.xpReward,
    this.completed = false,
  });

  Challenge copyWith({bool? completed}) {
    return Challenge(
      id: id,
      title: title,
      description: description,
      requiredExercises: requiredExercises,
      stats: stats,
      xpReward: xpReward,
      completed: completed ?? this.completed,
    );
  }
}