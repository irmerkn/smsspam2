// lib/main.dart
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'models/message.dart';
import 'data/message_repository.dart';
import 'services/spam_classifier.dart';
import 'services/sms_service.dart';

Future<void> _seedDemoMessagesIfEmpty(MessageRepository repo) async {
  final box = repo.box;
  if (box.isEmpty) {
    await repo.add(MessageModel(
      address: '850-XXX',
      body: 'Kredi fırsatı! Hemen tıkla: https://bit.ly/aaa',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isSpam: true,
      score: 3.8,
    ));
    await repo.add(MessageModel(
      address: '+90 5XX XXX XX XX',
      body: 'Yarın 14:00 buluşuyoruz, tamam mı?',
      timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
      isSpam: false,
      score: 0.4,
    ));
    await repo.add(MessageModel(
      address: 'KARGO',
      body: 'Kargonuz dağıtıma çıktı. Takip: tinyurl.com/xyz',
      timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
      isSpam: true,
      score: 2.9,
    ));
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MessageModelAdapter());
  await Hive.openBox<MessageModel>(MessageRepository.boxName);

  final repo = MessageRepository();
  final clf = SpamClassifier();
  final smsService = SmsService(repo, clf);

  // Yalnızca Android'de gerçek SMS dinleme
  final isAndroid = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
  if (isAndroid) {
    await smsService.start();
  } else {
    // Android değilse (macOS/Windows/Linux/Web) demo mesajları yükleyelim ki ekran boş kalmasın
    await _seedDemoMessagesIfEmpty(repo);
  }

  runApp(const MyApp());
}
