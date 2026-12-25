import 'package:manglish/manglish.dart';

void main() {
  final transliterator = ManglishTransliterator();

  print(transliterator.transliterate('namaskaram'));
  // നമസ്കാരം

  print(transliterator.transliterate('Enikku vishannu, ningalkku sughamano?'));
  // എനിക്ക് വിശന്നു, നിങ്ങൾക്ക് സുഖമാണോ?

  print('kEralam'.toMalayalam());
  // കേരളം

  print(transliterateManglish('malayalam'));
  // മലയാളം

  // Malayalam digits.
  const digits = ManglishTransliterator(malayalamDigits: true);
  print(digits.transliterate('2026'));
  // ൨൦൨൬

  // Reverse: Malayalam script back to Manglish.
  print(transliterateToManglish('നമസ്കാരം, എനിക്ക് സുഖമാണ്'));
  // namaskaram, enikku sukhamaanu

  print('ഞാൻ കേരളത്തിൽ ആണ്'.toManglish());
  // njan keralathil aanu

  // Numbers in Malayalam words.
  print(numberToWords(2026));
  // രണ്ടായിരത്തി ഇരുപത്തിയാറ്

  // Functional round trip: a paragraph of Manglish to Malayalam and
  // back, with a number spelled out along the way.
  const paragraph = 'namaskaram, njan vishnu aanu. njan keralathil aanu, '
      'enikku oru chaaya venam. innu nalla mazha aanu, '
      'ningalkku sughamano?';
  final malayalam = paragraph.toMalayalam();
  print(malayalam);
  print(malayalam.toManglish());
  print('2026 = ${numberToWords(2026)}');
  print(numberToWords(2026).toManglish());
}
