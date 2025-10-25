import 'package:flutter/material.dart';
import '../../core/models/analysis_result.dart';

class RiskResultCard extends StatelessWidget {
  final AnalysisResult? result;
  const RiskResultCard({super.key, this.result});

  @override
  Widget build(BuildContext context) {
    final hasRes = result != null;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2C3E50),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '🔍 Sonuç',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(hasRes ? (result!.levelColor) : 0xFF2C3E50),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              hasRes ? result!.level : 'RİSK SEVİYESİ: -',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: hasRes ? Colors.black : Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hasRes
                ? 'Tehlike Yüzdesi: %${result!.finalRiskPct.toStringAsFixed(1)}'
                : 'Tehlike Yüzdesi: -',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFFECF0F1),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Neden Bu Etiket?',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF17202A),
                borderRadius: BorderRadius.circular(8),
              ),
              child: SingleChildScrollView(
                child: Text(
                  hasRes
                      ? result!.finalReasons.map((e) => '• $e').join('\n')
                      : '—',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
