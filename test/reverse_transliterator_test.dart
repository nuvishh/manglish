import 'package:manglish/manglish.dart';
import 'package:test/test.dart';

void main() {
  const t = MalayalamToManglishTransliterator();

  String tr(String input) => t.transliterate(input);

  group('everyday words', () {
    test('greetings and common words', () {
      expect(tr('നമസ്കാരം'), 'namaskaram');
      expect(tr('കേരളം'), 'keralam');
      expect(tr('മലയാളം'), 'malayalam');
      expect(tr('സ്നേഹം'), 'sneham');
      expect(tr('സുഖം'), 'sukham');
      expect(tr('ശരി'), 'shari');
      expect(tr('നാളെ'), 'naale');
      expect(tr('ഇന്നലെ'), 'innale');
      expect(tr('ചായ'), 'chaaya');
      expect(tr('കാപ്പി'), 'kaappi');
    });

    test('pronouns and people', () {
      expect(tr('ഞാൻ'), 'njan');
      expect(tr('നിങ്ങൾ'), 'ningal');
      expect(tr('ഞങ്ങൾ'), 'njangal');
      expect(tr('അവൻ'), 'avan');
      expect(tr('അവൾ'), 'aval');
      expect(tr('ചേച്ചി'), 'chechi');
      expect(tr('ചേട്ടൻ'), 'chettan');
      expect(tr('കുഞ്ഞ്'), 'kunju');
      expect(tr('ഗുരു'), 'guru');
      expect(tr('ഒരു'), 'oru');
    });
  });

  group('word-final virama and chillu', () {
    test('final virama keeps its dropped u', () {
      expect(tr('എനിക്ക്'), 'enikku');
      expect(tr('എന്ത്'), 'enthu');
      expect(tr('അത്'), 'athu');
      expect(tr('ഇന്ന്'), 'innu');
      expect(tr('കണ്ണ്'), 'kannu');
      expect(tr('വീട്'), 'veedu');
      expect(tr('നോക്ക്'), 'nokku');
      expect(tr('കാറ്റ്'), 'kaattu');
    });

    test('chillu letters', () {
      expect(tr('സ്കൂൾ'), 'skool');
      expect(tr('അവൾ'), 'aval');
      expect(tr('കാർത്തിക'), 'kaarthika');
      expect(tr('വർഷം'), 'varsham');
      expect(tr('ആണ്'), 'aanu');
      expect(tr('നാല്'), 'naalu');
      expect(tr('പേര്'), 'peru');
      expect(tr('കണ്ണൂർ'), 'kannoor');
    });
  });

  group('vowels and signs', () {
    test('independent vowels', () {
      expect(tr('അമ്മ'), 'amma');
      expect(tr('ആന'), 'aana');
      expect(tr('ഇല'), 'ila');
      expect(tr('ഈച്ച'), 'eecha');
      expect(tr('ഉപ്പ്'), 'uppu');
      expect(tr('ഊര്'), 'ooru');
      expect(tr('എലി'), 'eli');
      expect(tr('ഏഴ്'), 'ezhu');
      expect(tr('ഐശ്വര്യം'), 'aishvaryam');
      expect(tr('ഒന്ന്'), 'onnu');
      expect(tr('ഓണം'), 'onam');
      expect(tr('ഔഷധം'), 'aushadham');
    });

    test('vowel signs', () {
      expect(tr('കല'), 'kala');
      expect(tr('കാല'), 'kaala');
      expect(tr('കിളി'), 'kili');
      expect(tr('കീഴ്'), 'keezhu');
      expect(tr('കുട'), 'kuda');
      expect(tr('കൂട്'), 'koodu');
      expect(tr('കൃഷി'), 'krushi');
      expect(tr('കെണി'), 'keni');
      expect(tr('കേളി'), 'keli');
      expect(tr('കൈ'), 'kai');
      expect(tr('കൊടി'), 'kodi');
      expect(tr('കോടി'), 'kodi');
      expect(tr('കൗതുകം'), 'kauthukam');
    });
  });

  group('conjuncts and assimilation', () {
    test('nasal assimilation as typed', () {
      expect(tr('സങ്കടം'), 'sankadam');
      expect(tr('തിങ്കൾ'), 'thingal');
      expect(tr('അഞ്ജലി'), 'anjali');
      expect(tr('പഞ്ചം'), 'pancham');
      expect(tr('രണ്ട്'), 'randu');
      expect(tr('കണ്ട'), 'kanda');
      expect(tr('ഉണ്ട്'), 'undu');
      expect(tr('വേണ്ട'), 'venda');
      expect(tr('അമ്പലം'), 'ambalam');
      expect(tr('എന്റെ'), 'ente');
    });

    test('geminates', () {
      expect(tr('എനിക്ക്'), 'enikku');
      expect(tr('അച്ചൻ'), 'achan');
      expect(tr('പത്തു'), 'pathu');
      expect(tr('കത്തി'), 'kathi');
      expect(tr('കൊട്ട'), 'kotta');
      expect(tr('അമ്മ'), 'amma');
      expect(tr('കല്ല്'), 'kallu');
      expect(tr('നിങ്ങൾക്ക്'), 'ningalkku');
    });

    test('special conjuncts', () {
      expect(tr('ക്ഷേത്രം'), 'kshethram');
      expect(tr('കൃഷ്ണൻ'), 'krishnan');
      expect(tr('ജ്ഞാനം'), 'jnanam');
      expect(tr('കാറ്റ്'), 'kaattu');
      expect(tr('ഹൃദയം'), 'hrudayam');
    });

    test('anusvara and visarga', () {
      expect(tr('മംഗളം'), 'mangalam');
      expect(tr('സംഭവം'), 'sambhavam');
      expect(tr('സംസാരം'), 'samsaaram');
      expect(tr('ദുഃഖം'), 'duhkham');
    });

    test('retroflexes fold to everyday spelling', () {
      expect(tr('മഴ'), 'mazha');
      expect(tr('പുഴ'), 'puzha');
      expect(tr('വഴി'), 'vazhi');
      expect(tr('കോഴിക്കോട്'), 'kozhikkodu');
      expect(tr('പാടം'), 'paadam');
    });
  });

  group('pass-through and digits', () {
    test('non-Malayalam passes through', () {
      expect(tr('Hello, കേരളം!'), 'Hello, keralam!');
      expect(tr('namaskaram'), 'namaskaram');
      expect(tr(''), '');
      expect(tr('123'), '123');
    });

    test('Malayalam digits become ASCII', () {
      expect(tr('൨൦൨൬'), '2026');
      expect(tr('വർഷം ൨൦൨൬'), 'varsham 2026');
    });

    test('sentences', () {
      expect(
        tr('നമസ്കാരം, എനിക്ക് സുഖമാണ്'),
        'namaskaram, enikku sukhamaanu',
      );
      expect(tr('ഞാൻ കേരളത്തിൽ ആണ്'), 'njan keralathil aanu');
      expect(tr('എനിക്ക് ഒരു ചായ വേണം'), 'enikku oru chaaya venam');
    });
  });

  group('API surface', () {
    test('top-level function and extension agree with the class', () {
      expect(transliterateToManglish('കേരളം'), 'keralam');
      expect('കേരളം'.toManglish(), 'keralam');
      expect(tr('കേരളം'), 'keralam');
    });
  });

  group('round trip', () {
    test('forward then reverse gives readable Manglish back', () {
      const words = [
        'namaskaram',
        'keralam',
        'enikku',
        'enthu',
        'oru',
        'sneham',
        'innu',
        'vannu',
        'ningal',
        'chechi',
        'veedu',
        'randu',
        'ambalam',
        'naale',
      ];
      for (final word in words) {
        expect(word.toMalayalam().toManglish(), word, reason: word);
      }
    });

    test('reverse then forward gives the Malayalam back', () {
      const words = ['കേരളം', 'എനിക്ക്', 'എന്ത്', 'ഒരു', 'സ്നേഹം', 'ഇന്ന്'];
      for (final word in words) {
        expect(word.toManglish().toMalayalam(), word, reason: word);
      }
    });
  });
}
