/// Information about Dart's keywords at each [language version][].
///
/// If you need to target a specific language version,
/// use [DartKeywords.forVersion] or [DartKeywords.forVersionOrNull].
/// Otherwise, [DartKeywords.latest] provides the keywords for
/// the latest language version this package supports.
///
/// Each keyword is a [DartKeyword],
/// whose [DartKeyword.kind] describes whether and where
/// it can be used as an identifier.
///
/// ```dart
/// import 'package:dart_keywords/dart_keywords.dart';
///
/// void main() {
///   final awaitKeyword = DartKeywords.latest.byName('await');
///   print(awaitKeyword?.kind); // DartKeywordKind.contextual
/// }
/// ```
///
/// [language version]: https://dart.dev/to/language-version
///
/// @docImport 'src/keyword.dart';
/// @docImport 'src/keywords_by_version.dart';
library;

export 'src/keyword.dart' show DartKeyword, DartKeywordKind;
export 'src/keywords_by_version.dart' show DartKeywords;
