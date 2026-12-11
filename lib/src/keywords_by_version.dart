import 'package:language_version/language_version.dart';
import 'package:meta/meta.dart';

import 'all_keywords.dart';
import 'keyword.dart';

/// The keywords of the Dart language at a specific [language version][].
///
/// To get the keywords at a language version,
/// use [DartKeywords.forVersion],
/// or [DartKeywords.forLatest] for
/// the latest language version this package supports.
/// Then look up a keyword with [byName] or [supportsKeyword],
/// or list every keyword with [allKeywords].
///
/// ```dart
/// final keywords = DartKeywords.forVersion(
///   const LanguageVersion.literal(3, 0),
/// );
///
/// if (keywords.supportsKeyword('sealed')) {
///   print('`sealed` is a keyword in Dart 3.0.');
/// }
/// ```
///
/// [language version]: https://dart.dev/to/language-version
final class DartKeywords {
  /// The latest language version that [DartKeywords.forVersion] supports,
  /// and the one that [DartKeywords.forLatest] uses.
  ///
  /// Newer releases of this package might increase this version.
  static const LanguageVersion latestSupportedLanguageVersion = .literal(3, 14);

  /// The earliest language version that [DartKeywords.forVersion] supports.
  static const LanguageVersion earliestSupportedLanguageVersion = .literal(
    1,
    0,
  );

  /// The language version whose keywords this instance describes.
  final LanguageVersion languageVersion;

  /// The keywords at [languageVersion], keyed by their normalized names.
  ///
  /// A name is normalized by
  /// trimming its surrounding whitespace and converting it to lowercase,
  /// so lookups in [byName] and [supportsKeyword] must
  /// normalize names the same way.
  final Map<String, DartKeyword> _keywords;

  /// Creates a [DartKeywords] for [latestSupportedLanguageVersion].
  ///
  /// To keep the same keywords after upgrading this package,
  /// use [DartKeywords.forVersion] with a specific version instead.
  factory DartKeywords.forLatest() =>
      DartKeywords.forVersion(latestSupportedLanguageVersion);

  /// Creates a [DartKeywords] for the specified [languageVersion].
  ///
  /// The result includes only the keywords available at [languageVersion],
  /// each described as of that version.
  ///
  /// Throws an [ArgumentError] if [languageVersion] is
  /// earlier than [earliestSupportedLanguageVersion] or
  /// later than [latestSupportedLanguageVersion].
  factory DartKeywords.forVersion(LanguageVersion languageVersion) {
    if (languageVersion < earliestSupportedLanguageVersion) {
      throw ArgumentError.value(
        languageVersion,
        'languageVersion',
        'Language version must be at least $earliestSupportedLanguageVersion.',
      );
    }
    if (languageVersion > latestSupportedLanguageVersion) {
      throw ArgumentError.value(
        languageVersion,
        'languageVersion',
        'Language version must not exceed $latestSupportedLanguageVersion.',
      );
    }
    final filteredKeywords = <String, DartKeyword>{
      for (final keyword in internalKeywords)
        if (keyword.introducedVersion <= languageVersion &&
            keyword.removedOrReplacedVersion == null)
          keyword.name.trim().toLowerCase(): keyword,
    };

    return DartKeywords._(languageVersion, filteredKeywords);
  }

  /// Creates an instance with the given [_keywords] at [languageVersion].
  ///
  /// The [_keywords] must already be filtered to [languageVersion] and
  /// keyed by normalized name, as [DartKeywords.forVersion] does.
  const DartKeywords._(this.languageVersion, this._keywords);

  /// All keywords at [languageVersion].
  ///
  /// The returned list should not be modified.
  @useResult
  List<DartKeyword> get allKeywords => _keywords.values.toList(growable: false);

  /// Returns the keyword named [name] at [languageVersion],
  /// or `null` if [name] isn't a keyword at that version.
  ///
  /// The lookup ignores surrounding whitespace and case in [name].
  /// To only check whether [name] is a keyword, use [supportsKeyword].
  ///
  /// ```dart
  /// final classKeyword = keywords.byName('class');
  /// if (classKeyword != null) {
  ///   print('`class` was introduced in ${classKeyword.introducedVersion}.');
  /// }
  /// ```
  @useResult
  DartKeyword? byName(String name) {
    final normalizedName = name.trim().toLowerCase();
    return _keywords[normalizedName];
  }

  /// Returns whether [name] is a keyword at [languageVersion].
  ///
  /// Like [byName], the lookup ignores
  /// surrounding whitespace and case in [name].
  @useResult
  bool supportsKeyword(String name) {
    final normalizedName = name.trim().toLowerCase();
    return _keywords.containsKey(normalizedName);
  }
}
