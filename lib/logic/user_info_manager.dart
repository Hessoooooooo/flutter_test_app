import 'package:sololeveling/data/models/user_info.dart';

class UserInfoManager {
  static final UserInfo currentUser = UserInfo(
    name: 'Hussien',
    age: 20,
    level: 1,
    rank: 'E',
    currentXP: 0,
    maxXP: 100,
    totalXP: 0,
    build: 'Assassin',
    avatarURL: null,
  );

}