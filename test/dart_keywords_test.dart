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
      expect(latest, const LanguageVersion.literal(3, 15));
      expect(DartKeywords.forVersion(latest).languageVersion, latest);
    });

    for (final version in const <LanguageVersion>[
      .literal(0, 9),
      .literal(3, 16),
    ]) {
      test('reports unsupported version $version and the supported range', () {
        const earliest = DartKeywords.earliestSupportedLanguageVersion;
        const latest = DartKeywords.latestSupportedLanguageVersion;
        final message =
            'Unsupported Dart language version $version. '
            'This package supports versions $earliest through $latest.';

        expect(
          () => DartKeywords.forVersion(version),
          throwsA(
            isA<ArgumentError>()
                .having((e) => e.name, 'name', 'languageVersion')
                .having((e) => e.invalidValue, 'invalidValue', version)
                .having((e) => e.message, 'message', message)
                .having((e) => e.toString(), 'toString()', endsWith(message)),
          ),
        );
      });
    }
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
      expect(DartKeywords.forVersionOrNull(const .literal(3, 16)), isNull);
    });
  });

  test('both lookups preserve a language version between SDK releases', () {
    const version = LanguageVersion.literal(2, 99);
    expect(DartKeywords.forVersion(version).languageVersion, version);
    expect(DartKeywords.forVersionOrNull(version)?.languageVersion, version);
  });

  test('DartKeywords.latest uses the latest supported version', () {
    expect(
      DartKeywords.latest.languageVersion,
      DartKeywords.latestSupportedLanguageVersion,
    );
  });

  group('DartKeywords equality and hashing', () {
    test('independent lookups of the same language version are equal', () {
      final first = DartKeywords.forVersion(LanguageVersion(3, 0));
      final second = DartKeywords.forVersionOrNull(const .literal(3, 0))!;

      expect(first, second);
      expect(second, first);
      expect(first.hashCode, second.hashCode);
    });

    test('distinguishes language versions with the same keywords', () {
      final earlier = DartKeywords.forVersion(const .literal(2, 19));
      final later = DartKeywords.forVersion(const .literal(2, 99));

      expect(earlier, isNot(later));
      expect({earlier, later}, hasLength(2));
    });

    test(
      'latest and an explicit lookup are interchangeable in sets and maps',
      () {
        final latest = DartKeywords.latest;
        final explicit = DartKeywords.forVersion(
          DartKeywords.latestSupportedLanguageVersion,
        );

        expect({latest, explicit}, hasLength(1));
        expect({latest: 'latest'}[explicit], 'latest');
      },
    );
  });

  test('DartKeywords.toString shows the requested language version', () {
    final keywords = DartKeywords.forVersion(const .literal(2, 99));
    expect(keywords.toString(), 'DartKeywords(languageVersion: 2.99)');
  });

  group('DartKeywords.allKeywords', () {
    for (final version in const <LanguageVersion>[
      // Includes `native` and the original entries for `async` and `Function`.
      .literal(1, 24),
      DartKeywords.latestSupportedLanguageVersion,
    ]) {
      test('sorts names alphabetically ignoring case at version $version', () {
        final keywords = DartKeywords.forVersion(version);
        final names = keywords.allKeywords.map((k) => k.name.toLowerCase());
        expect(names, orderedEquals(names.toList()..sort()));
      });
    }

    test('can be iterated more than once in the same order', () {
      final keywords = DartKeywords.latest.allKeywords;
      final firstPass = [for (final keyword in keywords) keyword.name];
      expect(keywords.map((k) => k.name), orderedEquals(firstPass));
    });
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

  group('DartKeyword equality and hashing', () {
    final before = DartKeywords.forVersion(const .literal(2, 3));
    final after = DartKeywords.forVersion(const .literal(2, 4));

    test('unchanged keywords are equal across language versions', () {
      final first = before.byName('class')!;
      final second = after.byName('class')!;

      expect(first, second);
      expect(first.hashCode, second.hashCode);
    });

    test('distinguishes keywords with different names', () {
      expect(after.byName('class')!, isNot(after.byName('if')!));
    });

    test('distinguishes a keyword before and after its kind changes', () {
      final contextual = before.byName('async')!;
      final unrestricted = after.byName('async')!;

      expect(contextual, isNot(unrestricted));
      expect({contextual, unrestricted}, hasLength(2));
    });
  });

  test('DartKeyword.toString shows the kind at the requested version', () {
    final before = DartKeywords.forVersion(const .literal(2, 3));
    final after = DartKeywords.forVersion(const .literal(2, 4));

    expect(
      before.byName('async')!.toString(),
      'DartKeyword(name: async, kind: contextual, introducedVersion: 1.9)',
    );
    expect(
      after.byName('async')!.toString(),
      'DartKeyword(name: async, kind: unrestricted, introducedVersion: 1.9)',
    );
  });

  group('DartKeyword.documentationLinks', () {
    final links = DartKeywords.latest.byName('final')!.documentationLinks;

    test('includes links for final variables and final classes', () {
      expect(
        links,
        containsAll([
          Uri.https('dart.dev', 'keyword/final'),
          Uri.https('dart.dev', 'keyword/final-class'),
        ]),
      );
    });

    test('can be iterated more than once in the same order', () {
      final firstPass = links.toList();
      expect(links, orderedEquals(firstPass));
    });
  });
}
