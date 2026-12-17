/// Manglish (Malayalam in Latin script) to Malayalam script transliteration.
///
/// ```dart
/// import 'package:manglish/manglish.dart';
///
/// void main() {
///   final t = ManglishTransliterator();
///   print(t.transliterate('namaskaram')); // നമസ്കാരം
///   print('kEralam'.toMalayalam()); // കേരളം
///   print(numberToWords(2026)); // രണ്ടായിരത്തി ഇരുപത്തിയാറ്
/// }
/// ```
library;

export 'src/number_words.dart';
export 'src/transliterator.dart';
