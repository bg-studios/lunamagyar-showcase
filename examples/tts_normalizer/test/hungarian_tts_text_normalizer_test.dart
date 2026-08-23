import 'package:lunamagyar_tts_showcase/hungarian_tts_text_normalizer.dart';
import 'package:test/test.dart';

void main() {
  group('HungarianTtsTextNormalizer', () {
    test('keeps displayed text untouched outside speech-only replacements', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Szia, alma!'),
        'Szia, alma!',
      );
    });

    test('nudges iOS TTS away from pronouncing hús like húsz', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('A hús friss.'),
        'A húss friss.',
      );
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Húst kérek.'),
        'Hússt kérek.',
      );
    });

    test('nudges iOS TTS to pronounce the final s in sós as sch', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Ez túl sós.'),
        'Ez túl sóss.',
      );
    });

    test('nudges iOS TTS to pronounce kés with a final sch sound', () {
      expect(HungarianTtsTextNormalizer.normalizeForSpeech('a kés'), 'a késs');
      expect(HungarianTtsTextNormalizer.normalizeForSpeech('Kés.'), 'Késs.');
    });

    test('keeps fáj together as one spoken word on iOS', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Fáj a lábam.'),
        'Fájj a lábam.',
      );
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Nem fáj.'),
        'Nem fájj.',
      );
    });

    test('uses dotted umlauts for long Hungarian umlauts in speech text', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Ő főz.'),
        'ö\u200D föz.',
      );
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Működik a hűtő.'),
        'Müködik a hütö.',
      );
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Ő itt van.'),
        'ö\u200D itt van.',
      );
    });

    test('keeps the long vowel in eső for iOS speech', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech(
          'Az eső után kisüt a nap.',
        ),
        'Az eső után kisüt a nap.',
      );
      expect(HungarianTtsTextNormalizer.normalizeForSpeech('Eső.'), 'Eső.');
    });

    test('keeps fő as a word instead of making iOS spell it', () {
      expect(HungarianTtsTextNormalizer.normalizeForSpeech('a fő'), 'a fő');
    });

    test('separates velem from jössz only in speech text', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Velem jössz?'),
        'Velem, jössz?',
      );
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Velem jössz most?'),
        'Velem, jössz most?',
      );
    });

    test('keeps idő as a word instead of making iOS spell it', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech(
          'Ha jó az idő, délután kirándulunk.',
        ),
        'Ha jó az idő, délután kirándulunk.',
      );
    });

    test('keeps nő as a word instead of making TTS spell it', () {
      expect(HungarianTtsTextNormalizer.normalizeForSpeech('a nő'), 'a nő');
      expect(HungarianTtsTextNormalizer.normalizeForSpeech('Nő.'), 'Nő.');
    });

    test('keeps cső as a word instead of making TTS spell it', () {
      expect(HungarianTtsTextNormalizer.normalizeForSpeech('a cső'), 'a cső');
      expect(HungarianTtsTextNormalizer.normalizeForSpeech('Cső.'), 'Cső.');
    });

    test('speaks WC as the Hungarian word vécé', () {
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('Hol van a WC?'),
        'Hol van a vécé?',
      );
      expect(
        HungarianTtsTextNormalizer.normalizeForSpeech('A WC-t keresem.'),
        'A vécé-t keresem.',
      );
    });
  });
}
