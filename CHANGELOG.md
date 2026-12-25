## 0.3.0

- Added reverse transliteration, Malayalam script → Manglish: `transliterateToManglish()`, `MalayalamToManglishTransliterator`, and the `toManglish()` String extension. Output is everyday lowercase Manglish (`കേരളം` → `keralam`, `എനിക്ക്` → `enikku`, `സ്കൂൾ` → `skool`); Malayalam digits become ASCII digits and non-Malayalam text passes through.
- Formatting fix in `number_words.dart` (pub.dev static analysis 40/50 → 50/50; 150/160 → 160/160).

## 0.2.0

- Added `numberToWords` (and the `num.toMalayalamWords()` extension): spells numbers out in Malayalam words in the Indian system (ആയിരം, ലക്ഷം, കോടി), e.g. `numberToWords(2026)` → രണ്ടായിരത്തി ഇരുപത്തിയാറ്. Scale groups are space-separated for readability by default; `joined: true` gives the traditional single-word form. Decimals are read digit by digit after ദശാംശം, negatives take a മൈനസ് prefix.

## 0.1.1

- Shortened the package description to meet pub.dev's 60–180 character guideline (fixes the 10-point "Follow Dart file conventions" deduction; 150/160 → 160/160).
- Documented the `malayalamDigits` field (8/8 public API elements documented).

## 0.1.0

- Initial release.
- Manglish (Latin script) to Malayalam script transliteration, pure Dart, zero dependencies.
- Mozhi-style scheme: vowel signs vs independent vowels, chillu letters (ൻ ർ ൽ ൾ ണ്), anusvara (ം), n-assimilation (ങ്ക ഞ്ച ണ്ട), geminates (ട്ട for `tt`, ത്ത via `tth`), word-final `u` handling (എനിക്ക്, എന്ത്, ഒരു).
- Sentence-case friendly: a capital at the start of a word is read as the short form (`Namaskaram` → നമസ്കാരം); capitals inside a word are long/retroflex (`kEralam` → കേരളം, `kaNda` → കണ്ട).
- Small built-in exceptions table for the most common ambiguous words (`keralam`, `malayalam`, `chechi`, `sneham`, `kanda`, `venam`, `venda`, `aano`, `aanu`, `innu`, `onnu`, `vannu` …).
- Optional Malayalam digits (`malayalamDigits: true`).
- `ManglishTransliterator`, `transliterateManglish()` and the `toMalayalam()` String extension.
