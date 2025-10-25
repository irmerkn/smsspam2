class SpamClassifier {
  const SpamClassifier();

  double score(String text, {String? sender}) {
    final t = text.toLowerCase();
    double s = 0;

    const keywords = [
      'kazandınız','hediye','kampanya','kredi','faiz','indirim','promosyon',
      'link','http://','https://','tinyurl','bit.ly','ow.ly','kargo','ödül',
      'ücretsiz','abonelik','iptal','bedava','kupon'
    ];
    for (final k in keywords) {
      if (t.contains(k)) s += 1.0;
    }

    final shortUrl = RegExp(r'(bit\.ly|t\.co|tinyurl\.com|goo\.gl|ow\.ly|cutt\.ly|shorturl)');
    if (shortUrl.hasMatch(t)) s += 1.5;

    final digits = RegExp(r"\d");
    final digitCount = digits.allMatches(t).length;
    if (digitCount >= 6) s += 0.7;

    if (RegExp(r'[A-ZÇĞİÖŞÜ]{6,}').hasMatch(text)) s += 0.5;
    if (sender != null && RegExp(r'^\d{4,6}|^850').hasMatch(sender)) s += 0.5;
    if (RegExp(r'!!|\?\?').hasMatch(text)) s += 0.3;

    return s;
  }

  bool isSpam(double score) => score >= 2.5;
}