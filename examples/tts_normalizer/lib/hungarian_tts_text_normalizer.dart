class HungarianTtsTextNormalizer {
  HungarianTtsTextNormalizer._();

  static const Map<String, String> _speechOnlyPhrasePronunciations = {
    // A short pause keeps iOS TTS from inserting an audible "mi" between
    // "Velem" and "jössz". The learner-facing sentence stays unchanged.
    'Velem jössz': 'Velem, jössz',
    'velem jössz': 'velem, jössz',
  };

  static const Map<String, String> _exactWordPronunciations = {
    'ö': 'ö\u200D',
    'fáj': 'fájj',
    'hús': 'húss',
    'húst': 'hússt',
    'húsok': 'hússok',
    'húsokat': 'hússokat',
    'kés': 'késs',
    'sós': 'sóss',
  };

  static const Set<String> _keepLongUmlautWords = {
    'cső',
    'eső',
    'fő',
    'idő',
    'nő',
  };

  static String normalizeForSpeech(String text) {
    if (text.isEmpty) return text;

    var speechText = text;
    for (final pronunciation in _speechOnlyPhrasePronunciations.entries) {
      speechText = speechText.replaceAll(
        pronunciation.key,
        pronunciation.value,
      );
    }

    return speechText.replaceAllMapped(
      RegExp(r"[\p{L}\p{M}]+", unicode: true),
      (match) {
        final originalWord = match.group(0)!;
        final lowercaseWord = originalWord.toLowerCase();

        if (lowercaseWord == 'wc') return 'vécé';

        final word = _keepLongUmlautWords.contains(lowercaseWord)
            ? originalWord
            : originalWord
                  .replaceAll('ő', 'ö')
                  .replaceAll('Ő', 'ö')
                  .replaceAll('ű', 'ü')
                  .replaceAll('Ű', 'ü');
        final replacement = _exactWordPronunciations[word.toLowerCase()];
        if (replacement == null) return word;

        if (word == word.toUpperCase()) {
          return replacement.toUpperCase();
        }

        if (_startsWithUppercase(word)) {
          return _capitalize(replacement);
        }

        return replacement;
      },
    );
  }

  static bool _startsWithUppercase(String text) {
    if (text.isEmpty) return false;

    final first = text.substring(0, 1);
    return first == first.toUpperCase() && first != first.toLowerCase();
  }

  static String _capitalize(String text) {
    if (text.isEmpty) return text;
    if (text.length == 1) return text.toUpperCase();

    return text.substring(0, 1).toUpperCase() + text.substring(1);
  }
}
