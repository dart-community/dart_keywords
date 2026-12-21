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

  group('DartKeywords.forVersionOrNull', () {
    for (final version in const <LanguageVersion>[
      DartKeywords.earliestSupportedLanguageVersion,
      DartKeywords.latestSupportedLanguageVersion,
    ]) {
      test('accepts Dart $version at the boundary of the supported range', () {
        final keywords = DartKeywords.forVersionOrNull(version);
        expect(keywords?.languageVersion, version);
      });
    }

    test('returns the keywords available at the requested version', () {
      const version = LanguageVersion.literal(2, 19);
      final keywords = DartKeywords.forVersionOrNull(version);
      expect(keywords?.languageVersion, version);
      expect(keywords?.byName('class')?.kind, DartKeywordKind.reserved);
      expect(keywords?.byName('sealed'), isNull);
    });

    test('returns null for versions below the supported range', () {
      expect(DartKeywords.forVersionOrNull(const .literal(0, 9)), isNull);
    });

    test('returns null for versions above the supported range', () {
      expect(DartKeywords.forVersionOrNull(const .literal(3, 15)), isNull);
    });
  });

  test('DartKeywords.latest uses the latest supported version', () {
    expect(
      DartKeywords.latest.languageVersion,
      DartKeywords.latestSupportedLanguageVersion,
    );
  });

  test('DartKeywords.allKeywords returns an unmodifiable list', () {
    final keywords = DartKeywords.latest.allKeywords;
    expect(() => keywords[0] = keywords[0], throwsUnsupportedError);
  });

  group('DartKeywords.byName', () {
    final keywords = DartKeywords.latest;

    test('finds exact matches', () {
      for (final name in const ['class', 'Function']) {
        expect(keywords.byName(name)?.name, name);
      }
    });

    test('returns null for an ordinary identifier', () {
      expect(keywords.byName('identifier'), isNull);
    });

    test('is case-sensitive', () {
      expect(keywords.byName('function'), isNull);
      expect(keywords.byName('Class'), isNull);
      expect(keywords.byName('CLASS'), isNull);
    });

    test('does not trim surrounding whitespace', () {
      expect(keywords.byName(' class'), isNull);
      expect(keywords.byName('class '), isNull);
    });
  });
}
