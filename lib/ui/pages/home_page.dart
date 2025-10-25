import 'package:flutter/material.dart';
import '../../analyzer/link_analyzer.dart';
import '../../analyzer/text_analyzer.dart';
import '../../analyzer/combine_risks.dart';
import '../../core/models/analysis_result.dart';
import '../widgets/risk_result_card.dart';
import '../../theme/app_theme.dart';
import 'about_page.dart';
import 'help_page.dart';
import 'settings_page.dart';
import 'history_page.dart';
import 'main_navigator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _numberCtrl = TextEditingController();
  final _smsCtrl = TextEditingController();

  AnalysisResult? _result;
  String _status =
      'Not: Bu araç eğitsel amaçlıdır. Kesin karar için resmi kanallardan doğrulayın.';

  void _analyze() {
    final number = _numberCtrl.text.trim();
    final sms = _smsCtrl.text.trim();

    if (sms.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen SMS içeriğini girin.')),
      );
      return;
    }

    final content = TextAnalyzer.analyze(number, sms);
    final link = LinkAnalyzer.analyze(sms);
    final combined = RiskCombiner.combine(
      contentRisk: content.riskPct,
      contentReasons: content.reasons,
      contentFlags: content.flags,
      linkRisk: link.riskPct,
      linkReasons: link.reasons,
      linkFound: link.linkFound,
    );

    setState(() {
      _result = AnalysisResult(
        contentRiskPct: content.riskPct,
        contentReasons: content.reasons,
        contentFlags: content.flags,
        linkRiskPct: link.riskPct,
        linkReasons: link.reasons,
        linkFound: link.linkFound,
        finalRiskPct: combined.finalRiskPct,
        level: combined.level,
        levelColor: combined.colorValue,
        finalReasons: combined.finalReasons,
      );
      _status =
          'Analiz tamamlandı. Linklere tıklama, para gönderme, kimlik bilgisi paylaşma.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.header,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Text(
                      '📱 SMS Güvenlik Analizi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppTheme.panel,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Gönderen Numara:',
                              style: TextStyle(color: Colors.white),
                            ),
                            const SizedBox(height: 6),
                            TextField(
                              controller: _numberCtrl,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                hintText: '+90 5XX ... veya +1 ...',
                                hintStyle: const TextStyle(
                                  color: Colors.white54,
                                ),
                                filled: true,
                                fillColor: const Color(0xFF17202A),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'SMS İçeriği:',
                              style: TextStyle(color: Colors.white),
                            ),
                            const SizedBox(height: 6),
                            Expanded(
                              child: TextField(
                                controller: _smsCtrl,
                                style: const TextStyle(color: Colors.white),
                                maxLines: null,
                                expands: true,
                                keyboardType: TextInputType.multiline,
                                decoration: InputDecoration(
                                  hintText: 'Mesajı buraya yapıştırın...',
                                  hintStyle: const TextStyle(
                                    color: Colors.white54,
                                  ),
                                  filled: true,
                                  fillColor: const Color(0xFF17202A),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _analyze,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2980B9),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                child: const Text('Analiz Et'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(flex: 2, child: RiskResultCard(result: _result)),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _status,
                  style: const TextStyle(color: Color(0xFFECF0F1)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
