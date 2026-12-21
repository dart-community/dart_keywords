import 'package:dart_keywords/dart_keywords.dart';
import 'package:language_version/language_version.dart';
import 'package:test/test.dart';

void main() {
  group('Keyword introductions', () {
    test('"enum" is already reserved in Dart 1.0', () {
      const version = LanguageVersion.literal(1, 0);
      final keyword = DartKeywords.forVersion(version).byName('enum');
      expect(keyword?.introducedVersion, version);
      expect(keyword?.kind, DartKeywordKind.reserved);
    });

    for (final (name, before, introduced, kind) in _keywordIntroductions) {
      test('"$name" first appears in Dart $introduced', () {
        final previous = DartKeywords.forVersion(before);
        expect(previous.byName(name), isNull, reason: 'Dart $before');

        final keyword = DartKeywords.forVersion(introduced).byName(name);
        expect(keyword?.introducedVersion, introduced);
        expect(keyword?.kind, kind);
      });
    }
  });

  group('Keyword kinds', () {
    test('"Function" becomes a built-in identifier in Dart 2.0', () {
      final dart2 = DartKeywords.forVersion(const .literal(2, 0));
      final keyword = dart2.byName('Function');
      expect(keyword?.kind, DartKeywordKind.builtInIdentifier);
      expect(keyword?.introducedVersion, const LanguageVersion.literal(1, 24));
    });

    test('"async" becomes unrestricted in Dart 2.4', () {
      final dart23 = DartKeywords.forVersion(const .literal(2, 3));
      final dart24 = DartKeywords.forVersion(const .literal(2, 4));
      expect(
        dart23.byName('async')?.kind,
        DartKeywordKind.contextual,
        reason: 'Dart 2.3',
      );

      final keyword = dart24.byName('async');
      expect(keyword?.kind, DartKeywordKind.unrestricted);
      expect(keyword?.introducedVersion, const LanguageVersion.literal(1, 9));
    });

    for (final version in const <LanguageVersion>[
      .literal(1, 0),
      .literal(2, 6),
    ]) {
      test('"on" is contextual in Dart $version', () {
        final keyword = DartKeywords.forVersion(version).byName('on');
        expect(keyword?.kind, DartKeywordKind.contextual);
      });
    }
  });

  group('"native"', () {
    for (final version in const <LanguageVersion>[
      .literal(1, 0),
      .literal(2, 14),
    ]) {
      test('is unrestricted in Dart $version', () {
        final keyword = DartKeywords.forVersion(version).byName('native');
        expect(keyword?.kind, DartKeywordKind.unrestricted);
      });
    }

    for (final version in const <LanguageVersion>[
      .literal(2, 15),
      DartKeywords.latestSupportedLanguageVersion,
    ]) {
      test('is no longer a keyword in Dart $version', () {
        final keywords = DartKeywords.forVersion(version);
        expect(keywords.byName('native'), isNull);
      });
    }
  });

  group('Keyword names and kinds', () {
    Map<String, DartKeywordKind> kindsByName(LanguageVersion version) => {
      for (final keyword in DartKeywords.forVersion(version).allKeywords)
        keyword.name: keyword.kind,
    };

    for (final (version, previous)
        in const <(LanguageVersion, LanguageVersion)>[
          (.literal(1, 25), .literal(1, 24)),
          (.literal(2, 99), .literal(2, 19)),
        ]) {
      test('match the preceding SDK release $previous at version $version', () {
        expect(kindsByName(version), kindsByName(previous));
      });
    }

    for (final version in const <LanguageVersion>[
      .literal(3, 11),
      .literal(3, 12),
      .literal(3, 13),
      .literal(3, 14),
      .literal(3, 15),
    ]) {
      test('match in Dart 3.10 and $version', () {
        expect(kindsByName(version), kindsByName(const .literal(3, 10)));
      });
    }
  });
}

/// Keywords introduced after Dart 1.0.
///
/// Each keyword is absent in `before` and
/// first appears in `introduced` with the given `kind`.
const List<
  (
    String name,
    LanguageVersion before,
    LanguageVersion introduced,
    DartKeywordKind kind,
  )
>
_keywordIntroductions = [
  ('deferred', .literal(1, 2), .literal(1, 3), .builtInIdentifier),
  ('async', .literal(1, 8), .literal(1, 9), .contextual),
  ('await', .literal(1, 8), .literal(1, 9), .contextual),
  ('sync', .literal(1, 8), .literal(1, 9), .unrestricted),
  ('yield', .literal(1, 8), .literal(1, 9), .contextual),
  ('covariant', .literal(1, 21), .literal(1, 22), .builtInIdentifier),
  ('Function', .literal(1, 23), .literal(1, 24), .unrestricted),
  ('interface', .literal(1, 24), .literal(2, 0), .builtInIdentifier),
  ('mixin', .literal(1, 24), .literal(2, 0), .builtInIdentifier),
  ('extension', .literal(2, 5), .literal(2, 6), .builtInIdentifier),
  ('late', .literal(2, 11), .literal(2, 12), .builtInIdentifier),
  ('required', .literal(2, 11), .literal(2, 12), .builtInIdentifier),
  ('base', .literal(2, 19), .literal(3, 0), .unrestricted),
  ('sealed', .literal(2, 19), .literal(3, 0), .unrestricted),
  ('when', .literal(2, 19), .literal(3, 0), .contextual),
  ('type', .literal(3, 2), .literal(3, 3), .contextual),
];
