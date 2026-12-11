import 'package:dart_keywords/dart_keywords.dart';
import 'package:language_version/language_version.dart';
import 'package:test/test.dart';

void main() {
  group('Dart keywords', () {
    test('Dart 3.11 through 3.14 have the same keywords as 3.10', () {
      Map<String, DartKeywordReserveType> keywordRestrictions(
        LanguageVersion version,
      ) => {
        for (final keyword in DartKeywords.forVersion(version).allKeywords)
          keyword.name: keyword.reserveType,
      };

      final baseline = keywordRestrictions(const .literal(3, 10));
      for (final version in const <LanguageVersion>[
        .literal(3, 11),
        .literal(3, 12),
        .literal(3, 13),
        .literal(3, 14),
      ]) {
        expect(keywordRestrictions(version), baseline, reason: 'Dart $version');
      }
    });

    test('forLatest uses the upper bound of the supported range', () {
      const latest = DartKeywords.latestSupportedLanguageVersion;
      expect(DartKeywords.forLatest().languageVersion, latest);
      expect(
        () => DartKeywords.forVersion(const .literal(3, 15)),
        throwsArgumentError,
      );
    });
  });
}
