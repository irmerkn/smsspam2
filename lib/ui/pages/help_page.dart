import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2B3E50),
      appBar: AppBar(
        title: const Text('Yardım'),
        backgroundColor: const Color(0xFF34495E),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          '🟢 YEŞİL: Güvenli - Herhangi bir risk tespit edilmedi.\n\n'
          '🟡 SARI: Şüpheli - Link veya anahtar kelimeler dikkat çekici.\n\n'
          '🔴 KIRMIZI: Yüksek Risk - Dolandırıcılık veya tehdit unsuru mevcut.\n\n'
          'Lütfen kırmızı mesajlarda hiçbir bağlantıya tıklamayın ve para göndermeyin.',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
