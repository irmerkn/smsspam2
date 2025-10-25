class AnalysisResult {
  final double contentRiskPct;
  final List<String> contentReasons;
  final Map<String, dynamic> contentFlags;

  final double linkRiskPct;
  final List<String> linkReasons;
  final bool linkFound;

  final double finalRiskPct;
  final String level;
  final int levelColor;
  final List<String> finalReasons;

  const AnalysisResult({
    required this.contentRiskPct,
    required this.contentReasons,
    required this.contentFlags,
    required this.linkRiskPct,
    required this.linkReasons,
    required this.linkFound,
    required this.finalRiskPct,
    required this.level,
    required this.levelColor,
    required this.finalReasons,
  });
}
