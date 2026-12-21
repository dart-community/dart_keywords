/// @docImport 'keywords_by_version.dart';
library;

import 'package:meta/meta.dart';

import 'keyword.dart';

/// The keyword entries for every language version this package supports.
///
/// Keep entries in alphabetical order by name, ignoring case.
/// [DartKeywords.allKeywords] preserves this order.
///
/// Entries for keywords that were removed or
/// whose kind changed stay in this list,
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
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/abstract'),
    ],
  ),
  InternalDartKeyword(
    name: 'as',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/as'),
    ],
  ),
  InternalDartKeyword(
    name: 'assert',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/assert'),
    ],
  ),
  InternalDartKeyword(
    name: 'async',
    kind: .contextual,
    introducedVersion: const .literal(1, 9),
    removedOrReplacedVersion: const .literal(2, 4),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/async'),
    ],
  ),
  InternalDartKeyword(
    name: 'async',
    kind: .unrestricted,
    introducedVersion: const .literal(1, 9),
    appliesFromVersion: const .literal(2, 4),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/async'),
    ],
  ),
  InternalDartKeyword(
    name: 'await',
    kind: .contextual,
    introducedVersion: const .literal(1, 9),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/await'),
    ],
  ),
  InternalDartKeyword(
    name: 'base',
    kind: .unrestricted,
    introducedVersion: const .literal(3, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/base'),
    ],
  ),
  InternalDartKeyword(
    name: 'break',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/break'),
    ],
  ),
  InternalDartKeyword(
    name: 'case',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/case'),
    ],
  ),
  InternalDartKeyword(
    name: 'catch',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/catch'),
    ],
  ),
  InternalDartKeyword(
    name: 'class',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/class'),
    ],
  ),
  InternalDartKeyword(
    name: 'const',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/const'),
    ],
  ),
  InternalDartKeyword(
    name: 'continue',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/continue'),
    ],
  ),
  InternalDartKeyword(
    name: 'covariant',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 22),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/covariant'),
    ],
  ),
  InternalDartKeyword(
    name: 'default',
    kind: .reserved,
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
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 3),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/deferred'),
    ],
  ),
  InternalDartKeyword(
    name: 'do',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/do'),
    ],
  ),
  InternalDartKeyword(
    name: 'dynamic',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/dynamic'),
    ],
  ),
  InternalDartKeyword(
    name: 'else',
    kind: .reserved,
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
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/enum'),
    ],
  ),
  InternalDartKeyword(
    name: 'export',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/export'),
    ],
  ),
  InternalDartKeyword(
    name: 'extends',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/extends'),
    ],
  ),
  // Extension methods were enabled by default in Dart 2.6 as a preview,
  // before becoming officially supported in Dart 2.7.
  InternalDartKeyword(
    name: 'extension',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(2, 6),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/extension'),
      Uri.https('dart.dev', 'language/extension-types'),
    ],
  ),
  InternalDartKeyword(
    name: 'external',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/external'),
    ],
  ),
  InternalDartKeyword(
    name: 'factory',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/factory'),
    ],
  ),
  InternalDartKeyword(
    name: 'false',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/false'),
    ],
  ),
  InternalDartKeyword(
    name: 'final',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/final'),
      Uri.https('dart.dev', 'keyword/final-class'),
    ],
  ),
  InternalDartKeyword(
    name: 'finally',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/finally'),
    ],
  ),
  InternalDartKeyword(
    name: 'for',
    kind: .reserved,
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
    kind: .unrestricted,
    introducedVersion: const .literal(1, 24),
    removedOrReplacedVersion: const .literal(2, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/Function'),
    ],
  ),
  InternalDartKeyword(
    name: 'Function',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 24),
    appliesFromVersion: const .literal(2, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/Function'),
    ],
  ),
  InternalDartKeyword(
    name: 'get',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/get'),
    ],
  ),
  InternalDartKeyword(
    name: 'hide',
    kind: .unrestricted,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/hide'),
    ],
  ),
  InternalDartKeyword(
    name: 'if',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/if'),
    ],
  ),
  InternalDartKeyword(
    name: 'implements',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/implements'),
    ],
  ),
  InternalDartKeyword(
    name: 'import',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/import'),
    ],
  ),
  InternalDartKeyword(
    name: 'in',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/in'),
    ],
  ),
  // Reserved as a built-in identifier in Dart 2.0,
  // ahead of interface classes in Dart 3.0.
  InternalDartKeyword(
    name: 'interface',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(2, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/interface'),
    ],
  ),
  InternalDartKeyword(
    name: 'is',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/is'),
    ],
  ),
  InternalDartKeyword(
    name: 'late',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(2, 12),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/late'),
    ],
  ),
  InternalDartKeyword(
    name: 'library',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/library'),
    ],
  ),
  // Reserved as a built-in identifier in Dart 2.0,
  // ahead of mixin declarations in Dart 2.1.
  InternalDartKeyword(
    name: 'mixin',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(2, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/mixin'),
    ],
  ),
  InternalDartKeyword(
    name: 'native',
    kind: .unrestricted,
    introducedVersion: const .literal(1, 0),
    removedOrReplacedVersion: const .literal(2, 15),
    documentationLinks: [
      Uri.https('github.com', 'dart-lang/sdk/issues/45451'),
    ],
  ),
  InternalDartKeyword(
    name: 'new',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/new'),
    ],
  ),
  InternalDartKeyword(
    name: 'null',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/null'),
    ],
  ),
  InternalDartKeyword(
    name: 'of',
    kind: .unrestricted,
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
    kind: .contextual,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/on'),
    ],
  ),
  InternalDartKeyword(
    name: 'operator',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/operator'),
    ],
  ),
  InternalDartKeyword(
    name: 'part',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/part'),
    ],
  ),
  InternalDartKeyword(
    name: 'required',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(2, 12),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/required'),
    ],
  ),
  InternalDartKeyword(
    name: 'rethrow',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/rethrow'),
    ],
  ),
  InternalDartKeyword(
    name: 'return',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/return'),
    ],
  ),
  InternalDartKeyword(
    name: 'sealed',
    kind: .unrestricted,
    introducedVersion: const .literal(3, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/sealed'),
    ],
  ),
  InternalDartKeyword(
    name: 'set',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/set'),
    ],
  ),
  InternalDartKeyword(
    name: 'show',
    kind: .unrestricted,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/show'),
    ],
  ),
  InternalDartKeyword(
    name: 'static',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/static'),
    ],
  ),
  InternalDartKeyword(
    name: 'super',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/super'),
    ],
  ),
  InternalDartKeyword(
    name: 'switch',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/switch'),
    ],
  ),
  InternalDartKeyword(
    name: 'sync',
    kind: .unrestricted,
    introducedVersion: const .literal(1, 9),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/sync'),
    ],
  ),
  InternalDartKeyword(
    name: 'this',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/this'),
    ],
  ),
  InternalDartKeyword(
    name: 'throw',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/throw'),
    ],
  ),
  InternalDartKeyword(
    name: 'true',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/true'),
    ],
  ),
  InternalDartKeyword(
    name: 'try',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/try'),
    ],
  ),
  // Implementations stopped accepting `type` as
  // the name of an extension in Dart 3.2,
  // even without the experiment flag for extension types,
  // ahead of extension types in Dart 3.3.
  InternalDartKeyword(
    name: 'type',
    kind: .contextual,
    introducedVersion: const .literal(3, 2),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/type'),
    ],
  ),
  InternalDartKeyword(
    name: 'typedef',
    kind: .builtInIdentifier,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/typedef'),
    ],
  ),
  InternalDartKeyword(
    name: 'var',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/var'),
    ],
  ),
  InternalDartKeyword(
    name: 'void',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/void'),
    ],
  ),
  InternalDartKeyword(
    name: 'when',
    kind: .contextual,
    introducedVersion: const .literal(3, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/when'),
    ],
  ),
  InternalDartKeyword(
    name: 'while',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/while'),
    ],
  ),
  InternalDartKeyword(
    name: 'with',
    kind: .reserved,
    introducedVersion: const .literal(1, 0),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/with'),
    ],
  ),
  InternalDartKeyword(
    name: 'yield',
    kind: .contextual,
    introducedVersion: const .literal(1, 9),
    documentationLinks: [
      Uri.https('dart.dev', 'keyword/yield'),
    ],
  ),
]);
