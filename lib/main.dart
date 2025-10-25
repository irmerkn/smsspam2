import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'ui/pages/start_page.dart';
import 'ui/pages/home_page.dart';
import 'ui/pages/main_navigator.dart';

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
      home: const StartPage(), // Splash / giriş
      routes: {
        '/start': (_) => const StartPage(),
        '/home': (_) => const HomePage(),
        '/main': (_) => const MainNavigator(), // Bottom bar'lı ana navigasyon
      },
    );
  }
}
