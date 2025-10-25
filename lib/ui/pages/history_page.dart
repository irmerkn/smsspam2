import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyData = [
      {
        'number': '+905333333333',
        'risk': 'KIRMIZI',
        'msg': 'Para gönderin lütfen...',
      },
      {
        'number': '+905551111111',
        'risk': 'SARI',
        'msg': 'E-devlet hesabınız bloke edilmiştir...',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF2B3E50),
      appBar: AppBar(
        title: const Text('Analiz Geçmişi'),
        backgroundColor: const Color(0xFF34495E),
      ),
      body: ListView.builder(
        itemCount: dummyData.length,
        itemBuilder: (context, index) {
          final item = dummyData[index];
          return Card(
            color: const Color(0xFF34495E),
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(
                item['number']!,
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                item['msg']!,
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: Text(
                item['risk']!,
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),
          );
        },
      ),
    );
  }
}
