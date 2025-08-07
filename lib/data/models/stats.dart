class UserStats {
  int body;
  int speed;
  int control;
  int stamina;
  int agility;
  int grip;
  int chest;
  int shoulders;
  int biceps;
  int triceps;
  int back;
  int abs;
  int quads;
  int hamstrings;
  int glutes;
  int calves;
  int upperBody;
  int lowerBody;
  int physique;
  int strength;
  int height;
  int weight;

  UserStats({
    required this.body,
    required this.speed,
    required this.control,
    required this.stamina,
    required this.agility,
    required this.grip,
    required this.chest,
    required this.shoulders,
    required this.biceps,
    required this.triceps,
    required this.back,
    required this.abs,
    required this.quads,
    required this.hamstrings,
    required this.glutes,
    required this.calves,
    required this.upperBody,
    required this.lowerBody,
    required this.physique,
    required this.strength,
    required this.height,
    required this.weight,
  });

  Map<String, dynamic> toMap() {
    return {
      'body': body,
      'speed': speed,
      'control': control,
      'stamina': stamina,
      'agility': agility,
      'grip': grip,
      'chest': chest,
      'shoulders': shoulders,
      'biceps': biceps,
      'triceps': triceps,
      'back': back,
      'abs': abs,
      'quads': quads,
      'hamstrings': hamstrings,
      'glutes': glutes,
      'calves': calves,
      'upperBody': upperBody,
      'lowerBody': lowerBody,
      'physique': physique,
      'strength' : strength,
      'height' : height,
      'weight' : weight
    };
  }

  factory UserStats.fromMap(Map<String, dynamic> map) {
    return UserStats(
      body: map['body'] ?? 1,
      speed: map['speed'] ?? 1,
      control: map['control'] ?? 1,
      stamina: map['stamina'] ?? 1,
      agility: map['agility'] ?? 1,
      grip: map['grip'] ?? 1,
      chest: map['chest'] ?? 1,
      shoulders: map['shoulders'] ?? 1,
      biceps: map['biceps'] ?? 1,
      triceps: map['triceps'] ?? 1,
      back: map['back'] ?? 1,
      abs: map['abs'] ?? 1,
      quads: map['quads'] ?? 1,
      hamstrings: map['hamstrings'] ?? 1,
      glutes: map['glutes'] ?? 1,
      calves: map['calves'] ?? 1,
      upperBody: map['upperBody'] ?? 1,
      lowerBody: map['lowerBody'] ?? 1,
      physique: map['physique'] ?? 1,
      strength: map['strength'] ?? 1,
      height: map['height'] ?? 1,
      weight: map['weight'] ?? 1,
    );
  }
}