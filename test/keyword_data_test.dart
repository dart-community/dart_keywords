import 'package:dart_keywords/src/all_keywords.dart';
import 'package:dart_keywords/src/keyword.dart';
import 'package:test/test.dart';

void main() {
  test('internalKeywords is unmodifiable', () {
    expect(
      () => internalKeywords[0] = internalKeywords[0],
      throwsUnsupportedError,
    );
  });

  group('Keyword ranges', () {
    test('start at or after the keyword was introduced', () {
      for (final entry in internalKeywords) {
        expect(
          entry.appliesFromVersion,
          greaterThanOrEqualTo(entry.introducedVersion),
          reason: '"${entry.name}" from Dart ${entry.appliesFromVersion}',
        );
      }
    });

    test('are nonempty and do not overlap for the same name', () {
      // If two ranges overlap, both apply when the later range starts.
      for (final entry in internalKeywords) {
        final start = entry.appliesFromVersion;
        final matches = internalKeywords
            .where((other) => other.name == entry.name)
            .where((other) => other.appliesTo(start));
        expect(
          matches,
          [same(entry)],
          reason: '"${entry.name}" in Dart $start',
        );
      }
    });
  });

  group('InternalDartKeyword equality and hashing', () {
    final entry = InternalDartKeyword(
      name: 'async',
      kind: .unrestricted,
      introducedVersion: const .literal(1, 9),
      appliesFromVersion: const .literal(2, 4),
    );

    test('ignores documentation links and the applicable version range', () {
      final other = InternalDartKeyword(
        name: 'async',
        kind: .unrestricted,
        introducedVersion: const .literal(1, 9),
        appliesFromVersion: const .literal(3, 0),
        removedOrReplacedVersion: const .literal(3, 1),
        documentationLinks: [Uri.https('dart.dev', 'keyword/async')],
      );

      expect(entry, other);
      expect(other, entry);
      expect(entry.hashCode, other.hashCode);
      expect({entry, other}, hasLength(1));
      expect({entry: 'async'}[other], 'async');
    });

    test('distinguishes different introduction versions', () {
      final other = InternalDartKeyword(
        name: 'async',
        kind: .unrestricted,
        introducedVersion: const .literal(2, 4),
      );

      expect(entry, isNot(other));
    });
  });

  test('InternalDartKeyword.documentationLinks is empty by default', () {
    final keyword = InternalDartKeyword(
      name: 'class',
      kind: .reserved,
      introducedVersion: const .literal(1, 0),
    );
    expect(keyword.documentationLinks, isEmpty);
  });

  test('InternalDartKeyword.documentationLinks is unmodifiable', () {
    for (final entry in internalKeywords) {
      final links = entry.documentationLinks;
      final reason = '"${entry.name}" from Dart ${entry.appliesFromVersion}';
      expect(links.clear, throwsUnsupportedError, reason: reason);
      if (links.isNotEmpty) {
        expect(
          () => links[0] = links[0],
          throwsUnsupportedError,
          reason: reason,
        );
      }
    }
  });

  test(
    'InternalDartKeyword.toString shows the original introduction version',
    () {
      final keyword = InternalDartKeyword(
        name: 'async',
        kind: .unrestricted,
        introducedVersion: const .literal(1, 9),
        appliesFromVersion: const .literal(2, 4),
      );

      expect(
        keyword.toString(),
        'Keyword(name: async, kind: DartKeywordKind.unrestricted, '
        'introducedVersion: 1.9)',
      );
    },
  );
}
