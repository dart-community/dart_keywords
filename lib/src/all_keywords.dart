/// @docImport 'keywords_by_version.dart';
library;

import 'package:meta/meta.dart';

import 'keyword.dart';

/// The keyword entries for every language version this package supports.
///
/// Entries for keywords that were removed or
/// whose reserve type changed stay in this list,
/// with [InternalDartKeyword.removedOrReplacedVersion]
/// marking when they stopped applying.
/// [DartKeywords.forVersion] selects the entries that
/// apply to a specific language version.
///
/// The list is unmodifiable, as every [DartKeywords] reads from it.
@internal
@useResult
final List<InternalDartKeyword> internalKeywords = .unmodifiableOf([
  InternalDartKeyword(
    name: 'abstract',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/abstract'),
    ],
  ),
  InternalDartKeyword(
    name: 'as',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/as'),
    ],
  ),
  InternalDartKeyword(
    name: 'assert',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/assert'),
    ],
  ),
  InternalDartKeyword(
    name: 'async',
    reserveType: DartKeywordReserveType.contextual,
    introducedVersion: const .literal(1, 9),
    removedOrReplacedVersion: const .literal(2, 4),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/async'),
    ],
  ),
  InternalDartKeyword(
    name: 'async',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(1, 9),
    appliesFromVersion: const .literal(2, 4),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/async'),
    ],
  ),
  InternalDartKeyword(
    name: 'await',
    reserveType: DartKeywordReserveType.contextual,
    introducedVersion: const .literal(1, 9),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/await'),
    ],
  ),
  InternalDartKeyword(
    name: 'base',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(3, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/base'),
    ],
  ),
  InternalDartKeyword(
    name: 'break',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/break'),
    ],
  ),
  InternalDartKeyword(
    name: 'case',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/case'),
    ],
  ),
  InternalDartKeyword(
    name: 'catch',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/catch'),
    ],
  ),
  InternalDartKeyword(
    name: 'class',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/class'),
    ],
  ),
  InternalDartKeyword(
    name: 'const',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/const'),
    ],
  ),
  InternalDartKeyword(
    name: 'continue',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/continue'),
    ],
  ),
  InternalDartKeyword(
    name: 'covariant',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 22),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/covariant'),
    ],
  ),
  InternalDartKeyword(
    name: 'default',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/default'),
    ],
  ),
  // The spec made `deferred` a built-in identifier in Dart 1.3,
  // and the analyzer enforced it from Dart 1.4,
  // ahead of deferred loading in Dart 1.6.
  InternalDartKeyword(
    name: 'deferred',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 3),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/deferred'),
    ],
  ),
  InternalDartKeyword(
    name: 'do',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/do'),
    ],
  ),
  InternalDartKeyword(
    name: 'dynamic',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/dynamic'),
    ],
  ),
  InternalDartKeyword(
    name: 'else',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/else'),
    ],
  ),
  // The spec and the analyzer reserved `enum` from Dart 1.0,
  // ahead of enums in Dart 1.9.
  // The VM reserved it from Dart 1.8 and dart2js from Dart 1.9
  // (https://github.com/dart-lang/sdk/issues/22478).
  InternalDartKeyword(
    name: 'enum',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/enum'),
    ],
  ),
  InternalDartKeyword(
    name: 'export',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/export'),
    ],
  ),
  InternalDartKeyword(
    name: 'extends',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/extends'),
    ],
  ),
  // Extension methods were enabled by default in Dart 2.6 as a preview,
  // before becoming officially supported in Dart 2.7.
  InternalDartKeyword(
    name: 'extension',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(2, 6),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/extension'),
      Uri.https('dart.dev', 'language/extension-types'),
    ],
  ),
  InternalDartKeyword(
    name: 'external',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/external'),
    ],
  ),
  InternalDartKeyword(
    name: 'factory',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/factory'),
    ],
  ),
  InternalDartKeyword(
    name: 'false',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/false'),
    ],
  ),
  InternalDartKeyword(
    name: 'final',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/final'),
      Uri.https('dart.dev', 'keyword/final-class'),
    ],
  ),
  InternalDartKeyword(
    name: 'finally',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/finally'),
    ],
  ),
  InternalDartKeyword(
    name: 'for',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/for'),
    ],
  ),
  // `Function` became a keyword with the function type syntax in Dart 1.24,
  // and the spec made it a built-in identifier in Dart 2.0.
  // Implementations didn't fully enforce that until Dart 2.18
  // (https://github.com/dart-lang/sdk/issues/45703).
  InternalDartKeyword(
    name: 'Function',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(1, 24),
    removedOrReplacedVersion: const .literal(2, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/Function'),
    ],
  ),
  InternalDartKeyword(
    name: 'Function',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 24),
    appliesFromVersion: const .literal(2, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/Function'),
    ],
  ),
  InternalDartKeyword(
    name: 'get',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/get'),
    ],
  ),
  InternalDartKeyword(
    name: 'hide',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/hide'),
    ],
  ),
  InternalDartKeyword(
    name: 'if',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/if'),
    ],
  ),
  InternalDartKeyword(
    name: 'implements',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/implements'),
    ],
  ),
  InternalDartKeyword(
    name: 'import',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/import'),
    ],
  ),
  InternalDartKeyword(
    name: 'in',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/in'),
    ],
  ),
  // Reserved as a built-in identifier in Dart 2.0,
  // ahead of interface classes in Dart 3.0.
  InternalDartKeyword(
    name: 'interface',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(2, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/interface'),
    ],
  ),
  InternalDartKeyword(
    name: 'is',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/is'),
    ],
  ),
  InternalDartKeyword(
    name: 'late',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(2, 12),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/late'),
    ],
  ),
  InternalDartKeyword(
    name: 'library',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/library'),
    ],
  ),
  // Reserved as a built-in identifier in Dart 2.0,
  // ahead of mixin declarations in Dart 2.1.
  InternalDartKeyword(
    name: 'mixin',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(2, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/mixin'),
    ],
  ),
  InternalDartKeyword(
    name: 'native',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(1, 0),
    removedOrReplacedVersion: const .literal(2, 15),
    documentationLinks: [
      Uri.https('github.com', 'dart-lang/sdk/issues/45451'),
    ],
  ),
  InternalDartKeyword(
    name: 'new',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/new'),
    ],
  ),
  InternalDartKeyword(
    name: 'null',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/null'),
    ],
  ),
  InternalDartKeyword(
    name: 'of',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/of'),
    ],
  ),
  // Implementations don't accept `on` as an identifier that starts
  // a statement directly after a `catch` or `on` clause.
  // Since Dart 2.6, they also don't accept it as the name of an extension,
  // though the grammar allows it
  // (https://github.com/dart-lang/sdk/issues/51755).
  InternalDartKeyword(
    name: 'on',
    reserveType: DartKeywordReserveType.contextual,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/on'),
    ],
  ),
  InternalDartKeyword(
    name: 'operator',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/operator'),
    ],
  ),
  InternalDartKeyword(
    name: 'part',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/part'),
    ],
  ),
  InternalDartKeyword(
    name: 'required',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(2, 12),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/required'),
    ],
  ),
  InternalDartKeyword(
    name: 'rethrow',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/rethrow'),
    ],
  ),
  InternalDartKeyword(
    name: 'return',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/return'),
    ],
  ),
  InternalDartKeyword(
    name: 'sealed',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(3, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/sealed'),
    ],
  ),
  InternalDartKeyword(
    name: 'set',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/set'),
    ],
  ),
  InternalDartKeyword(
    name: 'show',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/show'),
    ],
  ),
  InternalDartKeyword(
    name: 'static',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/static'),
    ],
  ),
  InternalDartKeyword(
    name: 'super',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/super'),
    ],
  ),
  InternalDartKeyword(
    name: 'switch',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/switch'),
    ],
  ),
  InternalDartKeyword(
    name: 'sync',
    reserveType: DartKeywordReserveType.never,
    introducedVersion: const .literal(1, 9),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/sync'),
    ],
  ),
  InternalDartKeyword(
    name: 'this',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/this'),
    ],
  ),
  InternalDartKeyword(
    name: 'throw',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/throw'),
    ],
  ),
  InternalDartKeyword(
    name: 'true',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/true'),
    ],
  ),
  InternalDartKeyword(
    name: 'try',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/try'),
    ],
  ),
  InternalDartKeyword(
    name: 'type',
    reserveType: DartKeywordReserveType.contextual,
    introducedVersion: const .literal(3, 3),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/type'),
    ],
  ),
  InternalDartKeyword(
    name: 'typedef',
    reserveType: DartKeywordReserveType.builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/typedef'),
    ],
  ),
  InternalDartKeyword(
    name: 'var',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/var'),
    ],
  ),
  InternalDartKeyword(
    name: 'void',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/void'),
    ],
  ),
  InternalDartKeyword(
    name: 'when',
    reserveType: DartKeywordReserveType.contextual,
    introducedVersion: const .literal(3, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/when'),
    ],
  ),
  InternalDartKeyword(
    name: 'with',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/with'),
    ],
  ),
  InternalDartKeyword(
    name: 'while',
    reserveType: DartKeywordReserveType.reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/while'),
    ],
  ),
  InternalDartKeyword(
    name: 'yield',
    reserveType: DartKeywordReserveType.contextual,
    introducedVersion: const .literal(1, 9),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/yield'),
    ],
  ),
]);
