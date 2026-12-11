import 'package:dart_keywords/dart_keywords.dart';
import 'package:language_version/language_version.dart';
import 'package:test/test.dart';

void main() {
  group('Dart keywords', () {
    test('Dart 3.11 through 3.14 have the same keywords as 3.10', () {
      Map<String, DartKeywordReserveType> keywordRestrictions(int minor) => {
        for (final keyword in DartKeywords.forVersion(
          LanguageVersion(3, minor),
        ).allKeywords)
          keyword.name: keyword.reserveType,
      };

      final baseline = keywordRestrictions(10);
      for (var minor = 11; minor <= 14; minor++) {
        expect(keywordRestrictions(minor), baseline, reason: 'Dart 3.$minor');
      }
    });

    test('forLatest uses the upper bound of the supported range', () {
      const latest = DartKeywords.latestSupportedLanguageVersion;
      expect(DartKeywords.forLatest().languageVersion, latest);
      expect(
        () => DartKeywords.forVersion(
          LanguageVersion(latest.major, latest.minor + 1),
        ),
        throwsArgumentError,
      );
    });
  });
}
