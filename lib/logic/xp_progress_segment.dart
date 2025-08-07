class XPProgressSegment {
  final int level;
  final double progressFraction;

  XPProgressSegment({
    required this.level,
    required this.progressFraction,
  });

  static List<XPProgressSegment> calculateSegments({
    required int oldXP,
    required int gainedXP,
    required int oldLevel,
    required int maxXP,
  }) {
    List<XPProgressSegment> segments = [];

    int currentLevel = oldLevel;
    int currentXP = oldXP;
    int remainingXP = gainedXP;
    int currentMaxXP = maxXP;

    while (remainingXP > 0) {
      int xpToLevelUp = currentMaxXP - currentXP;

      if (remainingXP >= xpToLevelUp) {
        // Full level up segment
        segments.add(
          XPProgressSegment(
            level: currentLevel,
            progressFraction: 1.0,
          ),
        );
        remainingXP -= xpToLevelUp;
        currentLevel++;
        currentXP = 0;
        // Increase maxXP for next level, capped to avoid runaway scaling if needed
        currentMaxXP = (currentMaxXP * 1.2).toInt();
      } else {
        // Partial progress for current segment
        final fraction = (currentXP + remainingXP) / currentMaxXP;
        // Remove any previous partial segment for this level if exists to avoid duplicates
        // (Sometimes partial can get added multiple times if called repeatedly)
        if (segments.isNotEmpty && segments.last.level == currentLevel && segments.last.progressFraction < 1.0) {
          segments.removeLast();
        }
        segments.add(
          XPProgressSegment(
            level: currentLevel,
            progressFraction: fraction.clamp(0.0, 1.0),
          ),
        );
        remainingXP = 0;
      }
    }

    // Handle case when gainedXP is zero or negative; ensure at least one segment
    if (segments.isEmpty) {
      segments.add(
        XPProgressSegment(
          level: currentLevel,
          progressFraction: (currentXP / currentMaxXP).clamp(0.0, 1.0),
        ),
      );
    }

    return segments;
  }
}