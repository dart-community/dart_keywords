import 'package:dart_keywords/dart_keywords.dart';
import 'package:language_version/language_version.dart';
import 'package:test/test.dart';

void main() {
  group('Keyword introductions', () {
    test('"enum" is already reserved in Dart 1.0', () {
      const version = LanguageVersion.literal(1, 0);
      final keyword = DartKeywords.forVersion(version).byName('enum');
      expect(keyword?.introducedVersion, version);
      expect(keyword?.reserveType, DartKeywordReserveType.reserved);
    });

    for (final (name, before, introduced, reserveType)
        in _keywordIntroductions) {
      test('"$name" first appears in Dart $introduced', () {
        final previous = DartKeywords.forVersion(before);
        expect(previous.byName(name), isNull, reason: 'Dart $before');
        expect(previous.supportsKeyword(name), isFalse, reason: 'Dart $before');

        final current = DartKeywords.forVersion(introduced);
        final keyword = current.byName(name);
        expect(keyword?.introducedVersion, introduced);
        expect(keyword?.reserveType, reserveType);
        expect(current.supportsKeyword(name), isTrue);
      });
    }
  });

  group('Reserve types', () {
    test('"Function" becomes a built-in identifier in Dart 2.0', () {
      final dart2 = DartKeywords.forVersion(const .literal(2, 0));
      final keyword = dart2.byName('Function');
      expect(keyword?.reserveType, DartKeywordReserveType.builtInIdentifier);
      expect(keyword?.introducedVersion, const LanguageVersion.literal(1, 24));
    });

    test('"async" becomes unrestricted in Dart 2.4', () {
      final dart23 = DartKeywords.forVersion(const .literal(2, 3));
      final dart24 = DartKeywords.forVersion(const .literal(2, 4));
      expect(
        dart23.byName('async')?.reserveType,
        DartKeywordReserveType.contextual,
        reason: 'Dart 2.3',
      );

      final keyword = dart24.byName('async');
      expect(keyword?.reserveType, DartKeywordReserveType.never);
      expect(keyword?.introducedVersion, const LanguageVersion.literal(1, 9));
    });

    for (final version in const <LanguageVersion>[
      .literal(1, 0),
      .literal(2, 6),
    ]) {
      test('"on" is contextual in Dart $version', () {
        final keyword = DartKeywords.forVersion(version).byName('on');
        expect(keyword?.reserveType, DartKeywordReserveType.contextual);
      });
    }
  });

  group('"native"', () {
    for (final version in const <LanguageVersion>[
      .literal(1, 0),
      .literal(2, 14),
    ]) {
      test('is unrestricted in Dart $version', () {
        final keywords = DartKeywords.forVersion(version);
        expect(
          keywords.byName('native')?.reserveType,
          DartKeywordReserveType.never,
        );
        expect(keywords.supportsKeyword('native'), isTrue);
      });
    }

    for (final version in const <LanguageVersion>[
      .literal(2, 15),
      DartKeywords.latestSupportedLanguageVersion,
    ]) {
      test('is no longer a keyword in Dart $version', () {
        final keywords = DartKeywords.forVersion(version);
        expect(keywords.byName('native'), isNull);
        expect(keywords.supportsKeyword('native'), isFalse);
      });
    }
  });

  group('Keyword names and reserve types', () {
    Map<String, DartKeywordReserveType> reserveTypes(
      LanguageVersion version,
    ) => {
      for (final keyword in DartKeywords.forVersion(version).allKeywords)
        keyword.name: keyword.reserveType,
    };

    for (final version in const <LanguageVersion>[
      .literal(3, 11),
      .literal(3, 12),
      .literal(3, 13),
      .literal(3, 14),
    ]) {
      test('match in Dart 3.10 and $version', () {
        expect(reserveTypes(version), reserveTypes(const .literal(3, 10)));
      });
    }
  });
}

/// Keywords introduced after Dart 1.0.
///
/// Each keyword is absent in `before` and
/// first appears in `introduced` with the given `reserveType`.
const List<
  (
    String name,
    LanguageVersion before,
    LanguageVersion introduced,
    DartKeywordReserveType reserveType,
  )
>
_keywordIntroductions = [
  ('deferred', .literal(1, 2), .literal(1, 3), .builtInIdentifier),
  ('async', .literal(1, 8), .literal(1, 9), .contextual),
  ('await', .literal(1, 8), .literal(1, 9), .contextual),
  ('sync', .literal(1, 8), .literal(1, 9), .never),
  ('yield', .literal(1, 8), .literal(1, 9), .contextual),
  ('covariant', .literal(1, 21), .literal(1, 22), .builtInIdentifier),
  ('Function', .literal(1, 23), .literal(1, 24), .never),
  ('interface', .literal(1, 24), .literal(2, 0), .builtInIdentifier),
  ('mixin', .literal(1, 24), .literal(2, 0), .builtInIdentifier),
  ('extension', .literal(2, 5), .literal(2, 6), .builtInIdentifier),
  ('late', .literal(2, 11), .literal(2, 12), .builtInIdentifier),
  ('required', .literal(2, 11), .literal(2, 12), .builtInIdentifier),
  ('base', .literal(2, 19), .literal(3, 0), .never),
  ('sealed', .literal(2, 19), .literal(3, 0), .never),
  ('when', .literal(2, 19), .literal(3, 0), .contextual),
  ('type', .literal(3, 2), .literal(3, 3), .contextual),
];
