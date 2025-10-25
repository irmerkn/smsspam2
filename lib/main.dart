import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'ui/pages/home_page.dart';
import 'ui/pages/start_page.dart';

void main() {
  runApp(const SmsRiskAnalyzerApp());
}

class SmsRiskAnalyzerApp extends StatelessWidget {
  const SmsRiskAnalyzerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SMS Güvenlik Analizi',
      theme: AppTheme.light,
      // 🔹 Başlangıç sayfası artık giriş (StartPage)
      home: const StartPage(),
      // (isteğe bağlı) Rota haritası:
      routes: {
        '/home': (_) => const HomePage(),
        '/start': (_) => const StartPage(),
      },
    );
  }
}
