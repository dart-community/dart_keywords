/// Information about Dart's keywords at each [language version][].
///
/// To look up the keywords at a language version,
/// create a [DartKeywords] with [DartKeywords.forVersion],
/// or with [DartKeywords.forLatest] for
/// the latest language version this package supports.
/// Each keyword is a [DartKeyword],
/// whose [DartKeyword.reserveType] describes whether and where
/// it can be used as an identifier.
///
/// ```dart
/// import 'package:dart_keywords/dart_keywords.dart';
///
/// void main() {
///   final keywords = DartKeywords.forLatest();
///   final sealedKeyword = keywords.byName('sealed');
///   print(sealedKeyword?.reserveType); // DartKeywordReserveType.contextual
/// }
/// ```
///
/// [language version]: https://dart.dev/to/language-version
///
/// @docImport 'src/keyword.dart';
/// @docImport 'src/keywords_by_version.dart';
library;

export 'src/keyword.dart' show DartKeyword, DartKeywordReserveType;
export 'src/keywords_by_version.dart' show DartKeywords;
