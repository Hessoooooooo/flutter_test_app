class UserInfo{
  String name;
  int age;
  int level;
  String rank;
  int currentXP;
  int maxXP;
  int totalXP;
  String build;
  String? avatarURL;

  UserInfo({
    required this.name,
    required this.age,
    required this.level,
    required this.rank,
    required this.currentXP,
    required this.maxXP,
    required this.totalXP,
    required this.build,
    this.avatarURL
});

}