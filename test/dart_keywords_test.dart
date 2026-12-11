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

    test('keywords are only supported once introduced', () {
      bool supportsSealed(LanguageVersion version) =>
          DartKeywords.forVersion(version).supportsKeyword('sealed');

      expect(supportsSealed(const .literal(2, 19)), isFalse);
      expect(supportsSealed(const .literal(3, 0)), isTrue);
    });

    test('asynchrony and generator keywords were introduced in 1.9', () {
      final dart18 = DartKeywords.forVersion(const .literal(1, 8));
      final dart19 = DartKeywords.forVersion(const .literal(1, 9));

      for (final name in const ['async', 'await', 'sync', 'yield']) {
        expect(dart18.supportsKeyword(name), isFalse, reason: name);
        expect(dart19.supportsKeyword(name), isTrue, reason: name);
      }
    });

    test('removed keywords are only supported before their removal', () {
      bool supportsNative(LanguageVersion version) =>
          DartKeywords.forVersion(version).supportsKeyword('native');

      expect(supportsNative(const .literal(1, 0)), isTrue);
      expect(supportsNative(const .literal(2, 14)), isTrue);
      expect(supportsNative(const .literal(2, 15)), isFalse);
      expect(supportsNative(const .literal(3, 14)), isFalse);
    });

    test('native was a contextual keyword', () {
      final native = DartKeywords.forVersion(
        const .literal(2, 14),
      ).byName('native');
      expect(native?.reserveType, DartKeywordReserveType.contextual);
    });
  });
}
