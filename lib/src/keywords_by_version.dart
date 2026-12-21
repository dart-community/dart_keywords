import 'package:language_version/language_version.dart';
import 'package:meta/meta.dart';

import 'all_keywords.dart';
import 'keyword.dart';

/// The keywords of the Dart language at a specific [language version][].
///
/// To get the keywords at a specific language version,
/// use [DartKeywords.forVersion].
/// If you prefer to get `null` for an unsupported version,
/// use [DartKeywords.forVersionOrNull].
/// For the latest language version this package supports,
/// use [DartKeywords.latest].
///
/// Then look up a keyword with [byName]
/// or iterate over all keywords with [allKeywords].
///
/// ```dart
/// final keywords = DartKeywords.forVersion(LanguageVersion(3, 0));
///
/// if (keywords.byName('sealed') != null) {
///   print('`sealed` is a keyword in Dart language version 3.0.');
/// }
/// ```
///
/// ## Supported language versions
///
/// This package supports every language version from
/// [earliestSupportedLanguageVersion] through
/// [latestSupportedLanguageVersion], inclusive.
///
/// If a version in that range falls between Dart SDK releases,
/// the keyword names and kinds match those of the preceding release.
/// For example, if you request language version `2.99`,
/// you get the same keywords as in `2.19` and [languageVersion] is `2.99`.
///
/// ## Language versions before Dart 2.8
///
/// Language versioning was introduced in Dart 2.8.
/// For earlier versions, this package describes the language as implemented
/// by the latest Dart SDK release at or before the requested version.
/// For example, `mixin` first appears in the results for version `2.0`,
/// when the Dart SDK began treating it as a built-in identifier.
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
@immutable
final class DartKeywords {
  /// The latest language version that this package supports,
  /// and the one that [DartKeywords.latest] uses.
  ///
  /// Newer releases of this package might increase this version.
  static const LanguageVersion latestSupportedLanguageVersion = .literal(3, 14);

  /// The earliest language version that this package supports.
  ///
  /// For how this package handles versions before Dart 2.8,
  /// reference the details in [DartKeywords].
  static const LanguageVersion earliestSupportedLanguageVersion = .literal(
    1,
    0,
  );

  /// The keywords at [latestSupportedLanguageVersion].
  ///
  /// To target a specific language version across package upgrades,
  /// use [DartKeywords.forVersion].
  static final DartKeywords latest = .forVersion(
    latestSupportedLanguageVersion,
  );

  /// The language version whose keywords this instance describes.
  final LanguageVersion languageVersion;

  /// The keywords at [languageVersion], keyed by their names.
  final Map<String, DartKeyword> _keywords;

  /// Creates a [DartKeywords] for the specified [languageVersion].
  ///
  /// The result includes only the keywords available at [languageVersion],
  /// each described as of that version.
  ///
  /// Throws an [ArgumentError] if [languageVersion] is
  /// earlier than [earliestSupportedLanguageVersion] or
  /// later than [latestSupportedLanguageVersion].
  /// To get `null` in that case, use [DartKeywords.forVersionOrNull].
  factory DartKeywords.forVersion(LanguageVersion languageVersion) =>
      forVersionOrNull(languageVersion) ??
      (throw _UnsupportedLanguageVersionError._(languageVersion));

  /// Returns the keywords at [languageVersion],
  /// or `null` if this package doesn't support that version.
  ///
  /// For versions from [earliestSupportedLanguageVersion] through
  /// [latestSupportedLanguageVersion], inclusive,
  /// the result contains the same keywords as [DartKeywords.forVersion].
  @useResult
  static DartKeywords? forVersionOrNull(LanguageVersion languageVersion) {
    if (languageVersion < earliestSupportedLanguageVersion ||
        languageVersion > latestSupportedLanguageVersion) {
      return null;
    }

    final filteredKeywords = <String, DartKeyword>{
      for (final keyword in internalKeywords)
        if (keyword.appliesTo(languageVersion)) keyword.name: keyword,
    };

    return DartKeywords._(languageVersion, filteredKeywords);
  }

  /// Creates an instance with the given [_keywords] at [languageVersion].
  ///
  /// The [_keywords] must already be filtered to [languageVersion] and
  /// keyed by name, as [forVersionOrNull] does.
  const DartKeywords._(this.languageVersion, this._keywords);

  /// All keywords at [languageVersion],
  /// in alphabetical order by name, ignoring case.
  @useResult
  Iterable<DartKeyword> get allKeywords => _keywords.values;

  /// Returns the keyword named [name] at [languageVersion],
  /// or `null` if [name] isn't a keyword at that version.
  ///
  /// As in Dart code, [name] must match the keyword exactly,
  /// including its case and without surrounding whitespace.
  /// For example, `byName('class')` finds a keyword,
  /// while `byName('Class')` and `byName(' class ')` return `null`.
  ///
  /// ```dart
  /// final classKeyword = DartKeywords.latest.byName('class');
  /// if (classKeyword != null) {
  ///   print('`class` was introduced in ${classKeyword.introducedVersion}.');
  /// }
  /// ```
  @useResult
  DartKeyword? byName(String name) => _keywords[name];

  /// Whether [other] is a [DartKeywords] with the same [languageVersion].
  ///
  /// Instances for different language versions are unequal
  /// even if those versions have the same keywords.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DartKeywords && languageVersion == other.languageVersion);

  /// A hash code based on [languageVersion].
  @override
  int get hashCode => languageVersion.hashCode;

  /// Returns a debug description with the requested [languageVersion].
  @override
  String toString() => 'DartKeywords(languageVersion: $languageVersion)';
}

/// The [ArgumentError] thrown by [DartKeywords.forVersion] when
/// this package doesn't support the requested language version.
final class _UnsupportedLanguageVersionError extends ArgumentError {
  /// Creates an error that reports [version] and the supported range.
  _UnsupportedLanguageVersionError._(LanguageVersion version)
    : super.value(
        version,
        'languageVersion',
        'Unsupported Dart language version $version. '
            'This package supports versions '
            '${DartKeywords.earliestSupportedLanguageVersion} through '
            '${DartKeywords.latestSupportedLanguageVersion}.',
      );

  // The message already includes the version.
  // `ArgumentError.toString()` would append
  // "Instance of 'LanguageVersion'" for the invalid value.
  @override
  String toString() => 'Invalid argument ($name): $message';
}
