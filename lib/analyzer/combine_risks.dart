import '../../theme/app_theme.dart';

class CombinedRisk {
  final double finalRiskPct;
  final String level;
  final int colorValue;
  final List<String> finalReasons;
  CombinedRisk(
    this.finalRiskPct,
    this.level,
    this.colorValue,
    this.finalReasons,
  );
}

class RiskCombiner {
  static CombinedRisk combine({
    required double contentRisk,
    required List<String> contentReasons,
    required Map<String, dynamic> contentFlags,
    required double linkRisk,
    required List<String> linkReasons,
    required bool linkFound,
  }) {
    final finalReasons = <String>[...contentReasons]
      ..addAll(linkFound ? linkReasons : const []);

    double finalRiskPct;
    String level;
    int color = AppTheme.panel.value;

    if (linkRisk >= 100) {
      finalRiskPct = linkRisk > 90 ? linkRisk : 90.0;
      level = "KIRMIZI (USOM Zararlı Uyarısı)";
      color = AppTheme.red.value;
    } else if (contentRisk >= 70) {
      finalRiskPct = [
        contentRisk,
        linkRisk,
        75.0,
      ].reduce((a, b) => a > b ? a : b);
      level = "KIRMIZI (Yüksek Risk)";
      color = AppTheme.red.value;
    } else {
      if (contentRisk >= 30 && contentRisk < 70) {
        if (!linkFound) {
          finalRiskPct = [contentRisk, 40.0].reduce((a, b) => a > b ? a : b);
          level = "SARI (Şüpheli / Dikkat)";
          color = AppTheme.yellow.value;
        } else {
          if (linkRisk >= 60) {
            finalRiskPct = [
              contentRisk,
              linkRisk,
              75.0,
            ].reduce((a, b) => a > b ? a : b);
            level = "KIRMIZI (Yüksek Risk)";
            color = AppTheme.red.value;
          } else {
            finalRiskPct = [contentRisk, 50.0].reduce((a, b) => a > b ? a : b);
            level = "SARI (Şüpheli / Linke Dikkat)";
            color = AppTheme.yellow.value;
          }
        }
      } else {
        if (!linkFound) {
          finalRiskPct = contentRisk < 25 ? contentRisk : 25.0;
          level = "YEŞİL (Genelde Güvenli)";
          color = AppTheme.green.value;
        } else {
          if (linkRisk >= 60) {
            finalRiskPct = [60.0, linkRisk].reduce((a, b) => a > b ? a : b);
            level = "SARI (Şüpheli Link)";
            color = AppTheme.yellow.value;
          } else {
            finalRiskPct = [
              35.0,
              linkRisk,
              contentRisk,
            ].reduce((a, b) => a > b ? a : b);
            level = "SARI (Bilinmeyen Link)";
            color = AppTheme.yellow.value;
          }
        }
      }
    }

    if (finalReasons.isEmpty) {
      finalReasons.add(
        "Belirgin tehdit, para talebi veya şüpheli link tespit edilmedi.",
      );
    }

    finalRiskPct = finalRiskPct.clamp(0.0, 100.0);
    return CombinedRisk(finalRiskPct, level, color, finalReasons);
  }
}
