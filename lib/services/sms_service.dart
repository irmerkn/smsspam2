// lib/services/sms_service.dart
import 'dart:io' show Platform;
import 'package:telephony/telephony.dart';
import 'package:permission_handler/permission_handler.dart';

import '../data/message_repository.dart';
import '../models/message.dart';
import 'spam_classifier.dart';

/// Android-only SMS listener service.
class SmsService {
  final Telephony _telephony = Telephony.instance;
  final MessageRepository _repo;
  final SpamClassifier _clf;

  SmsService(this._repo, this._clf);

  Future<void> start() async {
    // 1) Platform koruması
    if (!Platform.isAndroid) {
      // iOS/macOS/web’de bu servis çalışmaz.
      return;
    }

    // 2) Runtime izinlerini permission_handler ile iste
    final statuses = await [
      Permission.sms,
      // İstersen bildirim için: Permission.notification
    ].request();

    if (statuses[Permission.sms] != PermissionStatus.granted) {
      // Kullanıcı izin vermediyse dinleme başlatmayalım
      return;
    }

    // 3) SMS dinleme (telephony, Android)
    _telephony.listenIncomingSms(
      onNewMessage: (SmsMessage msg) async {
        final body = msg.body ?? '';
        final from = msg.address ?? 'Unknown';
        final sc = _clf.score(body, sender: from);

        final model = MessageModel(
          address: from,
          body: body,
          timestamp: DateTime.now(),
          isSpam: _clf.isSpam(sc),
          score: sc,
        );
        await _repo.add(model);
      },
      listenInBackground:
          true, // arka plan dinleme için ek Android ayarı gerekebilir
    );
  }

  Future<void> stop() async {
    // telephony paketi için açık bir stop yok (no-op)
  }
}
