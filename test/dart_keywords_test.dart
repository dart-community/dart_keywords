import 'package:dart_keywords/dart_keywords.dart';
import 'package:dart_keywords/src/all_keywords.dart';
import 'package:dart_keywords/src/keyword.dart';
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

    test('allKeywords returns an unmodifiable list', () {
      final allKeywords = DartKeywords.forLatest().allKeywords;
      expect(
        () => allKeywords[0] = allKeywords[0],
        throwsUnsupportedError,
      );
    });

    test('lookups match names exactly, as in Dart code', () {
      final keywords = DartKeywords.forLatest();
      expect(keywords.byName('Function')?.name, 'Function');
      expect(keywords.supportsKeyword('class'), isTrue);

      for (final name in const ['function', 'Class', 'CLASS', ' class']) {
        expect(keywords.byName(name), isNull, reason: "'$name'");
        expect(keywords.supportsKeyword(name), isFalse, reason: "'$name'");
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

    test('native was never reserved', () {
      final native = DartKeywords.forVersion(
        const .literal(2, 14),
      ).byName('native');
      expect(native?.reserveType, DartKeywordReserveType.never);
    });

    test('async became unrestricted in 2.4', () {
      DartKeyword? asyncAt(LanguageVersion version) =>
          DartKeywords.forVersion(version).byName('async');

      expect(
        asyncAt(const .literal(2, 3))?.reserveType,
        DartKeywordReserveType.contextual,
      );
      expect(
        asyncAt(const .literal(2, 4))?.reserveType,
        DartKeywordReserveType.never,
      );
      expect(
        asyncAt(const .literal(2, 4))?.introducedVersion,
        const LanguageVersion.literal(1, 9),
      );
    });

    test('keywords reserved ahead of or with their features', () {
      for (final (:name, :before, :introduced, :reserveType) in const [
        (
          name: 'enum',
          before: null,
          introduced: LanguageVersion.literal(1, 0),
          reserveType: DartKeywordReserveType.reserved,
        ),
        (
          name: 'deferred',
          before: LanguageVersion.literal(1, 2),
          introduced: LanguageVersion.literal(1, 3),
          reserveType: DartKeywordReserveType.builtInIdentifier,
        ),
        (
          name: 'interface',
          before: LanguageVersion.literal(1, 24),
          introduced: LanguageVersion.literal(2, 0),
          reserveType: DartKeywordReserveType.builtInIdentifier,
        ),
        (
          name: 'mixin',
          before: LanguageVersion.literal(1, 24),
          introduced: LanguageVersion.literal(2, 0),
          reserveType: DartKeywordReserveType.builtInIdentifier,
        ),
        (
          name: 'extension',
          before: LanguageVersion.literal(2, 5),
          introduced: LanguageVersion.literal(2, 6),
          reserveType: DartKeywordReserveType.builtInIdentifier,
        ),
      ]) {
        if (before != null) {
          expect(
            DartKeywords.forVersion(before).supportsKeyword(name),
            isFalse,
            reason: '$name in Dart $before',
          );
        }
        final keyword = DartKeywords.forVersion(introduced).byName(name);
        expect(keyword?.introducedVersion, introduced, reason: name);
        expect(keyword?.reserveType, reserveType, reason: name);
      }
    });

    test('Function became a built-in identifier in 2.0', () {
      DartKeyword? functionAt(LanguageVersion version) =>
          DartKeywords.forVersion(version).byName('Function');

      expect(functionAt(const .literal(1, 23)), isNull);
      expect(
        functionAt(const .literal(1, 24))?.reserveType,
        DartKeywordReserveType.never,
      );
      expect(
        functionAt(const .literal(2, 0))?.reserveType,
        DartKeywordReserveType.builtInIdentifier,
      );
      expect(
        functionAt(const .literal(2, 0))?.introducedVersion,
        const LanguageVersion.literal(1, 24),
      );
    });

    test('on was contextual before extensions', () {
      for (final version in const <LanguageVersion>[
        .literal(1, 0),
        .literal(2, 6),
      ]) {
        expect(
          DartKeywords.forVersion(version).byName('on')?.reserveType,
          DartKeywordReserveType.contextual,
          reason: 'Dart $version',
        );
      }
    });

    test('contextual and unrestricted keywords in the latest version', () {
      Set<String> namesWith(DartKeywordReserveType reserveType) => {
        for (final keyword in DartKeywords.forLatest().allKeywords)
          if (keyword.reserveType == reserveType) keyword.name,
      };

      expect(namesWith(DartKeywordReserveType.contextual), {
        'await',
        'on',
        'type',
        'when',
        'yield',
      });
      expect(namesWith(DartKeywordReserveType.never), {
        'async',
        'base',
        'hide',
        'of',
        'sealed',
        'show',
        'sync',
      });
    });
  });

  group('Keyword data', () {
    test('the keyword data is unmodifiable', () {
      expect(
        () => internalKeywords[0] = internalKeywords[0],
        throwsUnsupportedError,
      );
    });

    test('documentation links are unmodifiable', () {
      for (final entry in internalKeywords) {
        expect(
          () => entry.documentationLinks.add(Uri.https('example.com')),
          throwsUnsupportedError,
          reason: entry.name,
        );
      }
    });

    test('entries have valid, non-overlapping version ranges', () {
      bool endsBy(InternalDartKeyword entry, LanguageVersion version) =>
          switch (entry.removedOrReplacedVersion) {
            null => false,
            final end => end <= version,
          };

      final entriesByName = <String, List<InternalDartKeyword>>{};
      for (final entry in internalKeywords) {
        expect(
          entry.introducedVersion <= entry.appliesFromVersion,
          isTrue,
          reason: entry.name,
        );
        expect(
          endsBy(entry, entry.appliesFromVersion),
          isFalse,
          reason: entry.name,
        );
        (entriesByName[entry.name] ??= []).add(entry);
      }

      for (final MapEntry(key: name, value: entries) in entriesByName.entries) {
        for (final a in entries) {
          for (final b in entries) {
            if (identical(a, b)) continue;
            expect(
              endsBy(a, b.appliesFromVersion) ||
                  endsBy(b, a.appliesFromVersion),
              isTrue,
              reason: name,
            );
          }
        }
      }
    });
  });
}
