class ExerciseNode {
  final String id;
  final String name;
  final String description;
  final List<String> prerequisites; // Other node IDs
  final bool isSkill; // true = skill, false = regular exercise
  bool unlocked;

  ExerciseNode({
    required this.id,
    required this.name,
    required this.description,
    required this.prerequisites,
    this.isSkill = false,
    this.unlocked = false,
  });
}