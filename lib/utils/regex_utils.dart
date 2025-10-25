class RegexUtils {
  static final domainLike = RegExp(r"\b[A-Za-z0-9\-_]{1,63}\.[A-Za-z]{1,24}\b");

  static final Set<String> ignoreShorts = {
    'e.g',
    'i.e',
    'vs',
    'mr',
    'ms',
    'dr',
  };
}
