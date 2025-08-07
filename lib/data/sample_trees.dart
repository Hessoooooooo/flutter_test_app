import 'models/exercise_node.dart';
import 'models/skill_trees/skill_tree.dart';

final SkillTree calisthenicsTree = SkillTree(
  id: 'tree_calisthenics',
  name: 'Calisthenics',
  description: 'Master bodyweight strength with calisthenics.',
  nodes: [
    ExerciseNode(
      id: 'pushup_basic',
      name: 'Push-Ups',
      description: 'Start with basic push-ups to build upper body strength.',
      prerequisites: [],
      isSkill: false,
      unlocked: true,
    ),
    ExerciseNode(
      id: 'diamond_pushups',
      name: 'Diamond Push-Ups',
      description: 'A harder variation for more triceps engagement.',
      prerequisites: ['pushup_basic'],
      isSkill: false,
    ),
    ExerciseNode(
      id: 'human_flag',
      name: 'Human Flag',
      description: 'An advanced calisthenics skill.',
      prerequisites: ['diamond_pushups'],
      isSkill: true,
    ),
  ],
);