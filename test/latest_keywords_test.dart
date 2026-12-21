import 'package:dart_keywords/dart_keywords.dart';
import 'package:test/test.dart';

void main() {
  group('Dart ${DartKeywords.latestSupportedLanguageVersion}', () {
    void expectKeywords(DartKeywordReserveType type, Set<String> expected) {
      final actual = {
        for (final keyword in DartKeywords.forLatest().allKeywords)
          if (keyword.reserveType == type) keyword.name,
      };
      expect(expected.difference(actual), isEmpty, reason: 'Missing keywords');
      expect(
        actual.difference(expected),
        isEmpty,
        reason: 'Unexpected keywords',
      );
    }

    test('allKeywords contains each name only once', () {
      final seen = <String>{};
      for (final keyword in DartKeywords.forLatest().allKeywords) {
        expect(
          seen.add(keyword.name),
          isTrue,
          reason: 'Duplicate keyword "${keyword.name}"',
        );
      }
    });

    test('reserved words', () {
      expectKeywords(.reserved, {
        'assert',
        'break',
        'case',
        'catch',
        'class',
        'const',
        'continue',
        'default',
        'do',
        'else',
        'enum',
        'extends',
        'false',
        'final',
        'finally',
        'for',
        'if',
        'in',
        'is',
        'new',
        'null',
        'rethrow',
        'return',
        'super',
        'switch',
        'this',
        'throw',
        'true',
        'try',
        'var',
        'void',
        'with',
        'while',
      });
    });

    test('built-in identifiers', () {
      expectKeywords(.builtInIdentifier, {
        'abstract',
        'as',
        'covariant',
        'deferred',
        'dynamic',
        'export',
        'extension',
        'external',
        'factory',
        'Function',
        'get',
        'implements',
        'import',
        'interface',
        'late',
        'library',
        'mixin',
        'operator',
        'part',
        'required',
        'set',
        'static',
        'typedef',
      });
    });

    test('contextual keywords', () {
      expectKeywords(.contextual, {
        'await',
        'on',
        'type',
        'when',
        'yield',
      });
    });

    test('unrestricted keywords', () {
      expectKeywords(.never, {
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
}
