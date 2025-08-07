import 'package:sololeveling/data/models/exercise_node.dart';

class SkillTree {
  final String id;
  final String name;
  final String description;
  final List<ExerciseNode> nodes;

  SkillTree({
    required this.id,
    required this.name,
    required this.description,
    required this.nodes,
  });
}