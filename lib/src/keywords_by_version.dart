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
/// ## Language versions before Dart 2.8
///
/// Language versioning was introduced in Dart 2.8.
/// For earlier language versions, this package describes
/// the language as implemented by the Dart SDK release of the same version.
/// For example, it reports `mixin` as a keyword from Dart 2.0,
/// as that's when Dart SDKs began reserving it.
///
/// Dart SDKs from 2.8 until Dart 3 accept code at these earlier versions,
/// but don't always treat it the same way.
/// A language version only turns off the language features released after it,
/// and these SDKs consider every feature released from Dart 2.0 to 2.5
/// part of language version 2.0.
/// Earlier features, such as enums, are never turned off.
/// Changes that weren't tied to a language version
/// apply to code at every language version.
/// For example, `async` became usable as an identifier anywhere in Dart 2.4,
/// so later Dart SDKs accept it as one even in code that
/// opts into an earlier language version.
/// Dart 3 SDKs require a language version of 2.12 or later.
///
/// [language version]: https://dart.dev/to/language-version
final class DartKeywords {
  /// The latest language version that [DartKeywords.forVersion] supports,
  /// and the one that [DartKeywords.forLatest] uses.
  ///
  /// Newer releases of this package might increase this version.
  static const LanguageVersion latestSupportedLanguageVersion = .literal(3, 14);

  /// The earliest language version that [DartKeywords.forVersion] supports.
  ///
  /// For versions before language versioning was introduced in Dart 2.8,
  /// this package describes the Dart SDK release of the same version,
  /// as explained in the [DartKeywords] docs.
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
        if (keyword.appliesTo(languageVersion))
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
