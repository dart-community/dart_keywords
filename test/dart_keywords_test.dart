import 'package:dart_keywords/dart_keywords.dart';
import 'package:language_version/language_version.dart';
import 'package:test/test.dart';

void main() {
  group('DartKeywords.forVersion', () {
    test('accepts the earliest supported version', () {
      const earliest = DartKeywords.earliestSupportedLanguageVersion;
      expect(earliest, const LanguageVersion.literal(1, 0));
      expect(DartKeywords.forVersion(earliest).languageVersion, earliest);
    });

    test('accepts the latest supported version', () {
      const latest = DartKeywords.latestSupportedLanguageVersion;
      expect(latest, const LanguageVersion.literal(3, 14));
      expect(DartKeywords.forVersion(latest).languageVersion, latest);
    });

    test('throws ArgumentError for versions below the supported range', () {
      expect(
        () => DartKeywords.forVersion(const .literal(0, 9)),
        throwsArgumentError,
      );
    });

    test('throws ArgumentError for versions above the supported range', () {
      expect(
        () => DartKeywords.forVersion(const .literal(3, 15)),
        throwsArgumentError,
      );
    });
  });

  test('DartKeywords.forLatest uses the latest supported version', () {
    expect(
      DartKeywords.forLatest().languageVersion,
      DartKeywords.latestSupportedLanguageVersion,
    );
  });

  test('DartKeywords.allKeywords returns an unmodifiable list', () {
    final keywords = DartKeywords.forLatest().allKeywords;
    expect(() => keywords[0] = keywords[0], throwsUnsupportedError);
  });

  group('Keyword lookup', () {
    void expectNoMatch(String name) {
      final keywords = DartKeywords.forLatest();
      expect(keywords.byName(name), isNull, reason: 'byName("$name")');
      expect(
        keywords.supportsKeyword(name),
        isFalse,
        reason: 'supportsKeyword("$name")',
      );
    }

    test('finds exact matches', () {
      final keywords = DartKeywords.forLatest();
      for (final name in const ['class', 'Function']) {
        expect(keywords.byName(name)?.name, name);
        expect(
          keywords.supportsKeyword(name),
          isTrue,
          reason: 'supportsKeyword("$name")',
        );
      }
    });

    test('returns no match for an ordinary identifier', () {
      expectNoMatch('identifier');
    });

    test('is case-sensitive', () {
      expectNoMatch('function');
      expectNoMatch('Class');
      expectNoMatch('CLASS');
    });

    test('does not trim surrounding whitespace', () {
      expectNoMatch(' class');
      expectNoMatch('class ');
    });
  });
}
