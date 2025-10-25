import 'dart:core';

import '../data/known_bad_domains.dart';
import '../utils/regex_utils.dart';

class LinkAnalyzerResult {
  final double riskPct;
  final List<String> reasons;
  final bool linkFound;
  LinkAnalyzerResult(this.riskPct, this.reasons, this.linkFound);
}

const List<String> urlPatterns = [
  r"http[s]?://[^\s]+",
  r"\bbit\.ly\b",
  r"\btinyurl\.com\b",
  r"\bgoo\.gl\b",
  r"\bqr\.ae\b",
];

class LinkAnalyzer {
  static String extractDomain(String raw) {
    var s = raw.trim();
    s = s.replaceAll(RegExp(r"^[.,;:!?)(]+|[.,;:!?)(]+\$"), '');

    final lower = s.toLowerCase();
    if (lower.startsWith('http://') || lower.startsWith('https://')) {
      try {
        final uri = Uri.parse(lower);
        return (uri.host).toLowerCase();
      } catch (_) {
        // fallthrough
      }
    }
    if (!s.contains(' ') && s.contains('.')) {
      return lower;
    }
    return '';
  }

  static List<Map<String, String>> findUrlsAndDomains(String text) {
    final out = <Map<String, String>>[];
    final t = text;

    for (final pat in urlPatterns) {
      final reg = RegExp(pat, caseSensitive: false);
      for (final m in reg.allMatches(t)) {
        out.add({'match': m.group(0)!, 'type': 'http_or_known'});
      }
    }

    for (final m in RegexUtils.domainLike.allMatches(t)) {
      final s = m.group(0)!;
      final sClean = s.replaceAll(RegExp(r"^[.,;:!?)(]+|[.,;:!?)(]+\$"), '');
      final parts = sClean.split('.');
      final left = parts.first.toLowerCase();
      if (RegexUtils.ignoreShorts.contains(left)) continue;
      if (sClean.length >= 3 && left.isNotEmpty && parts.length >= 2) {
        final exists = out.any(
          (d) => d['match']!.toLowerCase() == sClean.toLowerCase(),
        );
        if (!exists) {
          out.add({'match': sClean, 'type': 'domain_like'});
        }
      }
    }

    return out;
  }

  static LinkAnalyzerResult analyze(String smsText) {
    final urls = findUrlsAndDomains(smsText);
    final linkFound = urls.isNotEmpty;
    if (!linkFound) {
      return LinkAnalyzerResult(0.0, ["Mesajda link tespit edilmedi."], false);
    }

    double linkRisk = 0.0;
    final reasons = <String>[];

    final domains = <String>{};
    for (final u in urls) {
      final dom = extractDomain(u['match']!);
      if (dom.isNotEmpty) domains.add(dom);
    }

    final badHits = domains.where((d) => knownBadDomains.contains(d)).toList();
    if (badHits.isNotEmpty) {
      return LinkAnalyzerResult(100.0, [
        'USOM zararlı listesinde işaretlenmiş alan ad(lar)ı tespit edildi: ${badHits.join(', ')}.',
      ], true);
    }

    final httpCount = urls.where((u) => u['type'] == 'http_or_known').length;
    final domLikeCount = urls.where((u) => u['type'] == 'domain_like').length;

    if (httpCount > 0) {
      linkRisk += 60;
      reasons.add(
        '$httpCount adet tıklanabilir kısa/uzun URL bulundu (kara listede değil ama dikkat).',
      );
    }
    if (domLikeCount > 0) {
      linkRisk += 30;
      reasons.add(
        '$domLikeCount adet şüpheli domain benzeri ifade tespit edildi (kara listede değil).',
      );
    }

    linkRisk = linkRisk.clamp(0.0, 100.0);

    if (reasons.isEmpty) {
      reasons.add(
        'Link bulundu fakat USOM listesinde zararlı olarak işaretlenmemiş.',
      );
    }

    return LinkAnalyzerResult(linkRisk.toDouble(), reasons, true);
  }
}
