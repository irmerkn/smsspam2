class PhoneUtils {
  static bool isForeignNumber(String number) {
    final n = number.trim().replaceAll(' ', '');
    if (n.startsWith('+')) {
      if (n.startsWith('+90')) return false;
      return true;
    }
    // 05XXXXXXXXX formatı
    final local = RegExp(r'^0?5\d{9}\$');
    if (local.hasMatch(n)) return false;
    return false;
  }
}
