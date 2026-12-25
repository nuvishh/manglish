/// Converts a number to Malayalam words.
///
/// ```dart
/// numberToWords(2026); // രണ്ടായിരത്തി ഇരുപത്തിയാറ്
/// numberToWords(2026, joined: true); // രണ്ടായിരത്തിയിരുപത്തിയാറ്
/// numberToWords(150000); // ഒരു ലക്ഷത്തി അമ്പതിനായിരം
/// numberToWords(3.5); // മൂന്ന് ദശാംശം അഞ്ച്
/// numberToWords(-5); // മൈനസ് അഞ്ച്
/// ```
///
/// Numbers follow the Indian system — ആയിരം (thousand), ലക്ഷം (lakh),
/// കോടി (crore) — and the crore part recurses, so values above a crore
/// read as e.g. ആയിരം കോടി.
///
/// By default the scale groups are separated with spaces for readability.
/// Pass [joined] to fuse them into the traditional single-word form;
/// the space before ലക്ഷം/കോടി is kept, as in രണ്ട് കോടി….
///
/// The fractional part of a [double] is read digit by digit after
/// ദശാംശം. Throws an [ArgumentError] for NaN.
String numberToWords(num value, {bool joined = false}) {
  if (value.isNaN) {
    throw ArgumentError.value(value, 'value', 'NaN has no Malayalam words');
  }
  if (value.isInfinite) {
    return value.isNegative ? 'മൈനസ് അനന്തം' : 'അനന്തം';
  }

  final buffer = StringBuffer();
  if (value < 0) buffer.write('മൈനസ് ');

  final abs = value.abs();
  final intPart = abs.truncate();
  buffer.write(intPart == 0 ? 'പൂജ്യം' : _render(intPart, joined: joined));

  final fraction = _fractionDigits(abs);
  if (fraction.isNotEmpty) {
    buffer.write(' ദശാംശം');
    for (final digit in fraction.split('')) {
      buffer.write(' ${_ones[int.parse(digit)]}');
    }
  }
  return buffer.toString();
}

/// Number extension for one-line conversion to Malayalam words.
extension ManglishNumberExtension on num {
  /// This number in Malayalam words. See [numberToWords].
  String toMalayalamWords({bool joined = false}) =>
      numberToWords(this, joined: joined);
}

/// The significant fractional digits of [abs], or '' if it is whole.
///
/// Uses the shortest round-trip decimal representation, so `3.50` reads
/// as `5` and float noise does not leak into the words.
String _fractionDigits(num abs) {
  if (abs is int) return '';
  final text = abs.toString();
  final dot = text.indexOf('.');
  if (dot < 0) return '';
  var fraction = text.substring(dot + 1);
  // Exponential notation for very large/small doubles: no readable
  // fraction to spell out.
  if (fraction.contains('e') || fraction.contains('E')) return '';
  fraction = fraction.replaceFirst(RegExp(r'0+$'), '');
  return fraction;
}

const _ones = [
  'പൂജ്യം',
  'ഒന്ന്',
  'രണ്ട്',
  'മൂന്ന്',
  'നാല്',
  'അഞ്ച്',
  'ആറ്',
  'ഏഴ്',
  'എട്ട്',
  'ഒമ്പത്',
];

const _teens = [
  'പത്ത്',
  'പതിനൊന്ന്',
  'പന്ത്രണ്ട്',
  'പതിമൂന്ന്',
  'പതിനാല്',
  'പതിനഞ്ച്',
  'പതിനാറ്',
  'പതിനേഴ്',
  'പതിനെട്ട്',
  'പത്തൊമ്പത്',
];

/// Tens words for 20, 30, … 90 and their oblique stems used before a
/// ones digit (ഇരുപത് → ഇരുപത്തി…).
const _tens = [
  'ഇരുപത്',
  'മുപ്പത്',
  'നാല്പത്',
  'അമ്പത്',
  'അറുപത്',
  'എഴുപത്',
  'എൺപത്',
  'തൊണ്ണൂറ്',
];
const _tensStems = [
  'ഇരുപത്തി',
  'മുപ്പത്തി',
  'നാല്പത്തി',
  'അമ്പത്തി',
  'അറുപത്തി',
  'എഴുപത്തി',
  'എൺപത്തി',
  'തൊണ്ണൂറ്റി',
];

/// Ones digit as it attaches to an oblique stem ending in ി: a യ is
/// inserted before vowel-initial ones (ഇരുപത്തി + യാറ്).
const _onesAfterStem = [
  '',
  'യൊന്ന്',
  'രണ്ട്',
  'മൂന്ന്',
  'നാല്',
  'യഞ്ച്',
  'യാറ്',
  'യേഴ്',
  'യെട്ട്',
  'യൊമ്പത്',
];

/// Hundreds words for 100, 200, … 900 and their oblique stems.
const _hundreds = [
  'നൂറ്',
  'ഇരുനൂറ്',
  'മുന്നൂറ്',
  'നാനൂറ്',
  'അഞ്ഞൂറ്',
  'അറുന്നൂറ്',
  'എഴുന്നൂറ്',
  'എണ്ണൂറ്',
  'തൊള്ളായിരം',
];
const _hundredsStems = [
  'നൂറ്റി',
  'ഇരുനൂറ്റി',
  'മുന്നൂറ്റി',
  'നാനൂറ്റി',
  'അഞ്ഞൂറ്റി',
  'അറുന്നൂറ്റി',
  'എഴുന്നൂറ്റി',
  'എണ്ണൂറ്റി',
  'തൊള്ളായിരത്തി',
];

/// A two-digit number (1–99) as a single word.
String _twoDigit(int n) {
  if (n < 10) return _ones[n];
  if (n < 20) return _teens[n - 10];
  final tens = n ~/ 10 - 2;
  final ones = n % 10;
  if (ones == 0) return _tens[tens];
  return _tensStems[tens] + _onesAfterStem[ones];
}

/// The stem a thousands multiplier (1–99) takes before ായിരം/ായിരത്തി,
/// e.g. 3 → മൂവ (മൂവായിരം), 25 → ഇരുപത്തിയയ്യ (ഇരുപത്തിയയ്യായിരം).
String _thousandStem(int m) {
  const ones = {
    2: 'രണ്ട',
    3: 'മൂവ',
    4: 'നാല',
    5: 'അയ്യ',
    6: 'ആറ',
    7: 'ഏഴ',
    8: 'എണ്ണ',
    9: 'ഒമ്പതിന',
  };
  const teens = {
    10: 'പതിന',
    11: 'പതിനൊന്ന',
    12: 'പന്ത്രണ്ട',
    13: 'പതിമൂവ',
    14: 'പതിനാല',
    15: 'പതിനയ്യ',
    16: 'പതിനാറ',
    17: 'പതിനേഴ',
    18: 'പതിനെട്ട',
    19: 'പത്തൊമ്പതിന',
  };
  const tens = {
    20: 'ഇരുപതിന',
    30: 'മുപ്പതിന',
    40: 'നാല്പതിന',
    50: 'അമ്പതിന',
    60: 'അറുപതിന',
    70: 'എഴുപതിന',
    80: 'എൺപതിന',
    90: 'തൊണ്ണൂറ',
  };
  const onesAfterStem = {
    1: 'യൊന്ന',
    2: 'രണ്ട',
    3: 'മൂവ',
    4: 'നാല',
    5: 'യയ്യ',
    6: 'യാറ',
    7: 'യേഴ',
    8: 'യെണ്ണ',
    9: 'യൊമ്പതിന',
  };
  if (m < 10) return ones[m]!;
  if (m < 20) return teens[m]!;
  if (m % 10 == 0) return tens[m]!;
  return _tensStems[m ~/ 10 - 2] + onesAfterStem[m % 10]!;
}

/// A thousands group: [m] (1–99) thousand, oblique when more follows.
String _thousands(int m, {required bool oblique}) {
  if (m == 1) return oblique ? 'ആയിരത്തി' : 'ആയിരം';
  return _thousandStem(m) + (oblique ? 'ായിരത്തി' : 'ായിരം');
}

/// The scale groups of [n] (≥ 1) as separate words, largest first.
List<String> _segments(int n, {required bool joined}) {
  final segments = <String>[];
  var rest = n;

  if (rest >= 10000000) {
    final crore = rest ~/ 10000000;
    rest %= 10000000;
    final multiplier = crore == 1 ? 'ഒരു' : _render(crore, joined: joined);
    segments.add('$multiplier കോടി');
  }
  if (rest >= 100000) {
    final lakh = rest ~/ 100000;
    rest %= 100000;
    final multiplier = lakh == 1 ? 'ഒരു' : _twoDigit(lakh);
    segments.add(rest > 0 ? '$multiplier ലക്ഷത്തി' : '$multiplier ലക്ഷം');
  }
  if (rest >= 1000) {
    final thousand = rest ~/ 1000;
    rest %= 1000;
    segments.add(_thousands(thousand, oblique: rest > 0));
  }
  if (rest >= 100) {
    final hundred = rest ~/ 100;
    rest %= 100;
    segments
        .add(rest > 0 ? _hundredsStems[hundred - 1] : _hundreds[hundred - 1]);
  }
  if (rest > 0) {
    segments.add(_twoDigit(rest));
  }
  return segments;
}

String _render(int n, {required bool joined}) {
  final segments = _segments(n, joined: joined);
  if (!joined) return segments.join(' ');
  var result = segments.first;
  for (final segment in segments.skip(1)) {
    result = _fuse(result, segment);
  }
  return result;
}

/// Fuses two adjacent groups in joined form: a യ is inserted between a
/// stem ending in ി and a vowel-initial group, whose independent vowel
/// becomes its sign (രണ്ടായിരത്തി + ഇരുപത് → രണ്ടായിരത്തിയിരുപത്),
/// with the special case നൂറ്റി + എട്ട് → നൂറ്റെട്ട്.
String _fuse(String prev, String next) {
  if (next == 'എട്ട്' && prev.endsWith('റ്റി')) {
    return '${prev.substring(0, prev.length - 1)}െട്ട്';
  }
  if (prev.endsWith('ി') && _startsWithVowel(next)) {
    final sign = _vowelSigns[next.codeUnitAt(0)] ?? '';
    return '$prevയ$sign${next.substring(1)}';
  }
  return '$prev$next';
}

/// Dependent vowel signs for the independent vowels, used when a
/// vowel-initial group fuses after യ (അ has no sign: യ + അഞ്ഞൂറ് →
/// യഞ്ഞൂറ്).
const _vowelSigns = {
  0x0D05: '', // അ
  0x0D06: 'ാ', // ആ
  0x0D07: 'ി', // ഇ
  0x0D08: 'ീ', // ഈ
  0x0D09: 'ു', // ഉ
  0x0D0A: 'ൂ', // ഊ
  0x0D0E: 'െ', // എ
  0x0D0F: 'േ', // ഏ
  0x0D10: 'ൈ', // ഐ
  0x0D12: 'ൊ', // ഒ
  0x0D13: 'ോ', // ഓ
  0x0D14: 'ൗ', // ഔ
};

bool _startsWithVowel(String word) {
  const vowels = {
    0x0D05, // അ
    0x0D06, // ആ
    0x0D07, // ഇ
    0x0D08, // ഈ
    0x0D09, // ഉ
    0x0D0A, // ഊ
    0x0D0B, // ഋ
    0x0D0E, // എ
    0x0D0F, // ഏ
    0x0D10, // ഐ
    0x0D12, // ഒ
    0x0D13, // ഓ
    0x0D14, // ഔ
  };
  return word.isNotEmpty && vowels.contains(word.codeUnitAt(0));
}
