import 'package:collection/collection.dart';

import '../utils/phone_utils.dart';

const List<String> suspiciousMoneyWords = [
  "iban",
  "eft",
  "havale",
  "para gönder",
  "para gonder",
  "ödeme yap",
  "odeme yap",
  "ücret gönder",
  "ucret gonder",
  "ücret yatır",
  "ucret yatir",
  "bana at",
  "bana gönder",
  "bana gonder",
  "btc",
  "kripto",
  "crypto",
  "usdt",
  "ödeme",
  "odeme",
  "para",
];

const List<String> legalPressureWords = [
  "icra",
  "haciz",
  "yasal işlem",
  "yasal islem",
  "dava açılacaktır",
  "dava acilacaktir",
  "icra takibi",
  "dosya takibi",
  "borcunuz",
  "borcunuzu",
  "ödemeniz gecikmiştir",
  "odemeniz gecikmistir",
  "son uyarı",
  "son uyari",
  "takip başlatılacaktır",
  "takip baslatilacaktir",
];

const List<String> phishKargoBankWords = [
  "ptt",
  "mng kargo",
  "yurtiçi kargo",
  "yurtici kargo",
  "arçelik",
  "arcelik",
  "ziraat",
  "vakıfbank",
  "vakifbank",
  "halkbank",
  "garanti",
  "is bankasi",
  "iş bankası",
  "is bankası",
  "e-devlet",
  "edevlet",
  "turkcell",
  "vodafone",
  "turk telekom",
  "hesabınız bloke",
  "hesabiniz bloke",
  "kartınız bloke",
  "kartiniz bloke",
  "şifrenizi girin",
  "sifrenizi girin",
  "şifrenizi doğrulayın",
  "sifrenizi dogrulayin",
];

const List<String> urgencyWords = [
  "hemen",
  "acil",
  "24 saat içinde",
  "24 saat icinde",
  "derhal",
  "şu anda",
  "su anda",
  "acilen",
  "anında",
  "aninda",
  "hemen öde",
  "hemen ode",
  "şimdi öde",
  "simdi ode",
];

class TextAnalyzerResult {
  final double riskPct;
  final List<String> reasons;
  final Map<String, dynamic> flags;

  TextAnalyzerResult(this.riskPct, this.reasons, this.flags);
}

class TextAnalyzer {
  static TextAnalyzerResult analyze(String number, String smsText) {
    final text = (smsText).toLowerCase().trim();

    double risk = 0.0;
    final reasons = <String>[];

    final foreign = PhoneUtils.isForeignNumber(number);
    if (foreign) {
      risk += 25;
      reasons.add("Numara yurtdışı formatında (+90 dışı).");
    }

    bool hasAny(List<String> toks) =>
        toks.firstWhereOrNull((w) => text.contains(w)) != null;

    final hasMoney = hasAny(suspiciousMoneyWords);
    final hasLegal = hasAny(legalPressureWords);
    final hasOfficial = hasAny(phishKargoBankWords);
    final hasUrgency = hasAny(urgencyWords);

    if (hasMoney) {
      risk += 35;
      reasons.add("Para transferi / IBAN / ödeme talebi tespit edildi.");
    }
    if (hasLegal) {
      risk += 50;
      reasons.add("İcra / haciz / yasal işlem tehdidi var.");
    }
    if (hasOfficial) {
      risk += 10;
      reasons.add("Resmi kurum / banka / operatör adı geçiyor.");
    }
    if (hasUrgency) {
      risk += 15;
      reasons.add("Acil / derhal baskısı bulunuyor.");
    }

    if (foreign && (hasMoney || hasLegal)) {
      if (risk < 80) risk = 80;
      reasons.add(
        "Yurtdışı numaradan para isteği / icra tehdidi (yüksek risk).",
      );
    }

    final tokens = text.split(RegExp(r"\s+"));
    final tokenCount = tokens.where((e) => e.trim().isNotEmpty).length;
    final isAllCaps =
        smsText.trim().isNotEmpty &&
        smsText.trim() == smsText.trim().toUpperCase();

    if (tokenCount <= 5 && (hasMoney || hasLegal)) {
      risk += 15;
      reasons.add(
        "Mesaj çok kısa ama tehdit/para içeriyor (otomatik spam tarzı).",
      );
    }
    if (isAllCaps && (hasMoney || hasLegal)) {
      risk += 10;
      reasons.add("Tamamen büyük harfli agresif dil kullanıyor.");
    }

    if (hasMoney && hasLegal) {
      if (risk < 85) risk = 85;
      reasons.add(
        "Para talebi ile icra tehdidi birlikte (yüksek risk paterni).",
      );
    }

    final contentRiskPct = risk.clamp(0.0, 100.0);
    final flags = <String, dynamic>{
      'foreign': foreign,
      'has_money': hasMoney,
      'has_legal': hasLegal,
      'has_official': hasOfficial,
      'has_urgency': hasUrgency,
      'all_caps': isAllCaps,
      'token_count': tokenCount,
    };

    if (reasons.isEmpty) {
      reasons.add("Belirgin tehdit dili ya da para talebi saptanmadı.");
    }

    return TextAnalyzerResult(contentRiskPct.toDouble(), reasons, flags);
  }
}
