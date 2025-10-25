import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2B3E50),
      appBar: AppBar(
        title: const Text('Hakkında'),
        backgroundColor: const Color(0xFF34495E),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          '📱 SMS Güvenlik Analizi Uygulaması\n\n'
          'Bu uygulama dolandırıcılık veya tehdit içeren SMS mesajlarını analiz eder. '
          'USOM kara listesi, anahtar kelime analizi ve bağlantı kontrolü yaparak risk seviyesini belirler.\n\n'
          'Geliştirici: Ayşe İrem Erkan\n'
          'Sürüm: 1.0.0',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
