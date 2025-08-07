enum MainRank { F, E, D, C, B, A, S, SPLUS }

class Rank {
  final String tier;     // 'F' to 'SPLUS'
  final int subrank;     // 1 to 4

  const Rank(this.tier, this.subrank);

}