/// Transliterates Malayalam script to Manglish (Malayalam written in
/// Latin letters) — the reverse of [ManglishTransliterator].
///
/// The output is everyday Manglish, the way people actually type:
/// lowercase, long `e`/`o` written plain (`e`, `o`), retroflexes folded
/// onto their dental twins (`t`, `d`, `n`, `l`, `r`), and a word-final
/// virama read with its dropped `u` (`എന്ത്` → `enthu`, `എനിക്ക്` →
/// `enikku`). It is meant to be readable, not a reversible encoding:
/// `കേരളം` → `keralam`, `നമസ്കാരം` → `namaskaram`, `സ്കൂൾ` → `skool`.
///
/// ```dart
/// final t = MalayalamToManglishTransliterator();
/// t.transliterate('നമസ്കാരം, എനിക്ക് സുഖമാണ്'); // namaskaram, enikku sughamanu
/// 'കേരളം'.toManglish(); // keralam
/// ```
class MalayalamToManglishTransliterator {
  /// Creates a reverse transliterator.
  const MalayalamToManglishTransliterator();

  /// Transliterates [input] from Malayalam script to Manglish.
  ///
  /// Non-Malayalam text (Latin letters, spaces, punctuation, ASCII
  /// digits) passes through unchanged; Malayalam digits (൦–൯) become
  /// ASCII digits.
  String transliterate(String input) {
    final out = StringBuffer();
    var i = 0;
    while (i < input.length) {
      if (_isMalayalamLetter(input[i])) {
        var j = i;
        while (j < input.length && _isMalayalamLetter(input[j])) {
          j++;
        }
        out.write(_transliterateWord(input.substring(i, j)));
        i = j;
      } else {
        out.write(_digits[input[i]] ?? input[i]);
        i++;
      }
    }
    return out.toString();
  }
}

/// Transliterates [input] from Malayalam script to Manglish.
String transliterateToManglish(String input) =>
    const MalayalamToManglishTransliterator().transliterate(input);

/// String extension for one-line reverse transliteration.
extension MalayalamExtension on String {
  /// Transliterates this Malayalam string to Manglish.
  String toManglish() => transliterateToManglish(this);
}

// Independent vowels. Long e/o are written plain, as in everyday typing
// (കേരളം → keralam, not keeralam).
const Map<String, String> _vowels = {
  'അ': 'a',
  'ആ': 'aa',
  'ഇ': 'i',
  'ഈ': 'ee',
  'ഉ': 'u',
  'ഊ': 'oo',
  'ഋ': 'ru',
  'എ': 'e',
  'ഏ': 'e',
  'ഐ': 'ai',
  'ഒ': 'o',
  'ഓ': 'o',
  'ഔ': 'au',
};

// Vowel signs (the vowel after a consonant).
const Map<String, String> _vowelSigns = {
  'ാ': 'aa',
  'ി': 'i',
  'ീ': 'ee',
  'ു': 'u',
  'ൂ': 'oo',
  'ൃ': 'ru',
  'െ': 'e',
  'േ': 'e',
  'ൈ': 'ai',
  'ൊ': 'o',
  'ോ': 'o',
  'ൗ': 'au',
  'ൌ': 'au',
};

// Consonants, folded to everyday Manglish: retroflexes share the dental
// spelling (ട/ത → th/t as typed, ഡ/ദ → d, ണ/ന → n, ള/ല → l, റ/ര → r).
const Map<String, String> _consonants = {
  'ക': 'k',
  'ഖ': 'kh',
  'ഗ': 'g',
  'ഘ': 'gh',
  'ങ': 'ng',
  'ച': 'ch',
  'ഛ': 'chh',
  'ജ': 'j',
  'ഝ': 'jh',
  'ഞ': 'nj',
  'ട': 't',
  'ഠ': 'th',
  'ഡ': 'd',
  'ഢ': 'dh',
  'ണ': 'n',
  'ത': 'th',
  'ഥ': 'th',
  'ദ': 'd',
  'ധ': 'dh',
  'ന': 'n',
  'പ': 'p',
  'ഫ': 'ph',
  'ബ': 'b',
  'ഭ': 'bh',
  'മ': 'm',
  'യ': 'y',
  'ര': 'r',
  'ല': 'l',
  'വ': 'v',
  'ശ': 'sh',
  'ഷ': 'sh',
  'സ': 's',
  'ഹ': 'h',
  'ള': 'l',
  'ഴ': 'zh',
  'റ': 'r',
};

// Chillu letters (single code points): ൻ ർ ൽ ൾ ണ് ൿ.
const Map<String, String> _chillu = {
  '\u0D7B': 'n', // ൻ
  '\u0D7C': 'r', // ർ
  '\u0D7D': 'l', // ൽ
  '\u0D7E': 'l', // ൾ
  '\u0D7A': 'n', // ണ്
  '\u0D7F': 'k', // ൿ
};

const Map<String, String> _digits = {
  '൦': '0',
  '൧': '1',
  '൨': '2',
  '൩': '3',
  '൪': '4',
  '൫': '5',
  '൬': '6',
  '൭': '7',
  '൮': '8',
  '൯': '9',
};

const _virama = '്';
const _anusvara = 'ം';
const _visarga = 'ഃ';

// Common words where the plain rules would give an uncommon spelling —
// mostly word-final chillu/virama `u` that everyday typing keeps or
// drops against the general rule.
const Map<String, String> _exceptions = {
  'ആണ്': 'aanu',
  'നാല്': 'naalu',
  'പേര്': 'peru',
  'ബസ്': 'bas',
  'കുഞ്ഞ്': 'kunju',
  'നമസ്കാരം': 'namaskaram',
  'മലയാളം': 'malayalam',
  'ഞാൻ': 'njan',
  'ജ്ഞാനം': 'jnanam',
  'തിങ്കൾ': 'thingal',
  'കൃഷ്ണൻ': 'krishnan',
  'കൃഷ്ണ': 'krishna',
};

bool _isMalayalamLetter(String ch) {
  final code = ch.codeUnitAt(0);
  // Malayalam block, excluding digits (handled as pass-through digits).
  return code >= 0x0D01 && code <= 0x0D7F && !_digits.containsKey(ch);
}

String _transliterateWord(String word) {
  final exception = _exceptions[word];
  if (exception != null) return exception;

  // Strip joiner controls; atomic chillu already carry their meaning.
  final chars =
      word.split('').where((c) => c != '\u200D' && c != '\u200C').toList();
  final out = StringBuffer();
  var i = 0;
  var prevWasVowel = false;

  String? at(int index) => index < chars.length ? chars[index] : null;

  while (i < chars.length) {
    final ch = chars[i];

    final vowel = _vowels[ch];
    if (vowel != null) {
      out.write(vowel);
      prevWasVowel = true;
      i++;
      continue;
    }

    final chillu = _chillu[ch];
    if (chillu != null) {
      // മാണ് → maanu, ആണ് → aanu: chillu ണ് after ാ keeps its u.
      final keepU = ch == '\u0D7A' && i > 0 && chars[i - 1] == 'ാ';
      out.write(keepU ? 'nu' : chillu);
      prevWasVowel = false;
      i++;
      continue;
    }

    if (ch == _anusvara) {
      out.write(_anusvaraLatin(at(i + 1)));
      i++;
      continue;
    }
    if (ch == _visarga) {
      out.write('h');
      i++;
      continue;
    }

    var consonant = _consonants[ch];
    // ട is voiced (d) after a vowel or nasal — വീട് → veedu, രണ്ട് →
    // randu, പാടം → paadam — and plain t elsewhere (കാറ്റ് → kaattu).
    // പ after മ് is b: അമ്പലം → ambalam.
    final geminateHead = at(i + 1) == _virama && at(i + 2) == ch;
    if (ch == 'ട' &&
        !geminateHead &&
        (prevWasVowel ||
            (i >= 2 && chars[i - 1] == _virama && chars[i - 2] == 'ണ'))) {
      consonant = 'd';
    } else if (ch == 'പ' &&
        i >= 2 &&
        chars[i - 1] == _virama &&
        chars[i - 2] == 'മ') {
      consonant = 'b';
    }
    if (consonant == null) {
      // Stray sign or unknown Malayalam char: pass through.
      out.write(ch);
      i++;
      continue;
    }

    final next = at(i + 1);
    if (next == _virama) {
      final after = at(i + 2);
      if (after == null) {
        // Word-final virama keeps its dropped u: എന്ത് → enthu.
        out.write('${consonant}u');
        prevWasVowel = false;
        i += 2;
        continue;
      }
      final (head, consumeTail) = _conjunctHead(ch, consonant, after);
      out.write(head);
      i += 2;
      if (consumeTail) {
        // ക്ഷ/ജ്ഞ/ന്റ/റ്റ already include the tail consonant; only its
        // vowel sign (if any) remains to be read.
        final sign = _vowelSigns[at(i + 1) ?? ''];
        if (at(i + 1) == _virama) {
          if (at(i + 2) == null) out.write('u');
          i += 2;
        } else if (sign != null) {
          out.write(sign);
          i += 2;
        } else {
          out.write('a');
          i += 1;
        }
      }
      prevWasVowel = false;
      continue;
    }

    final sign = next == null ? null : _vowelSigns[next];
    if (sign != null) {
      out.write('$consonant$sign');
      prevWasVowel = true;
      i += 2;
    } else {
      // Inherent a.
      out.write('${consonant}a');
      prevWasVowel = true;
      i++;
    }
  }
  return out.toString();
}

/// Latin for the first half of a conjunct `head + virama + tail`.
///
/// Nasals assimilate the way people type them (ങ്ക → nk in `thingal`,
/// ണ്ട → nd in `randu`, ഞ്ച → nch in `pancham`), ക്ഷ/ജ്ഞ/ന്റ/റ്റ are
/// single units (`ksh`, `jn`, `nt`, `tt`), and a doubled digraph
/// consonant is written once (ത്ത → th in `pathu`, ച്ച → ch in
/// `chechi`) while a doubled single letter doubles (ക്ക → kk).
(String, bool) _conjunctHead(String head, String latin, String tail) {
  if (head == 'ക' && tail == 'ഷ') return ('ksh', true);
  if (head == 'ജ' && tail == 'ഞ') return ('jn', true);
  if (head == 'ന' && tail == 'റ') return ('nt', true);
  if (head == 'റ' && tail == 'റ') return ('tt', true);
  if (head == tail) {
    return (latin.length == 1 ? latin : '', false);
  }
  if ((head == 'ങ' || head == 'ഞ' || head == 'ണ') &&
      _consonants.containsKey(tail)) {
    return ('n', false);
  }
  return (latin, false);
}

/// Anusvara before [next]: `n` before stop consonants (മംഗളം →
/// mangalam), `m` elsewhere and word-finally (സ്നേഹം → sneham,
/// സംഭവം → sambhavam).
String _anusvaraLatin(String? next) {
  if (next == null) return 'm';
  const stops = 'കഖഗഘചഛജഝടഠഡഢതഥദധ';
  return stops.contains(next) ? 'n' : 'm';
}
