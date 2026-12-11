/// @docImport 'keywords_by_version.dart';
library;

import 'package:language_version/language_version.dart';
import 'package:meta/meta.dart';

/// A keyword of the Dart language.
///
/// Not every keyword is reserved.
/// Many can still be used as identifiers in some or all places,
/// as described by their [reserveType].
///
/// To get a keyword, look it up by name with [DartKeywords.byName],
/// or list every keyword with [DartKeywords.allKeywords].
abstract final class DartKeyword {
  /// The keyword exactly as written in Dart code,
  /// such as `class`, `async`, or `Function`.
  @useResult
  String get name;

  /// Where, if anywhere, this keyword can be used as an identifier.
  ///
  /// For example, `class` is [DartKeywordReserveType.reserved],
  /// so it can't be used as an identifier anywhere,
  /// while `show` is [DartKeywordReserveType.never],
  /// so it can be used as one anywhere.
  ///
  /// A keyword's reserve type can change between language versions,
  /// so this reflects the [DartKeywords.languageVersion] of
  /// the [DartKeywords] that provided this keyword.
  @useResult
  DartKeywordReserveType get reserveType;

  /// Links to documentation and other authoritative resources
  /// about this keyword, such as its page on dart.dev.
  ///
  /// A keyword with multiple uses,
  /// such as `final` for both variables and classes,
  /// might have a link for each.
  /// If no documentation is available, the list is empty.
  ///
  /// The list is unmodifiable.
  @useResult
  List<Uri> get documentationLinks;

  /// The Dart [language version][] that introduced this keyword.
  ///
  /// This can be earlier than the language feature that uses the keyword,
  /// as some keywords were reserved in advance.
  /// For example, `mixin` was introduced in Dart 2.0,
  /// ahead of mixin declarations in Dart 2.1.
  ///
  /// For a keyword introduced before language versioning existed in Dart 2.8,
  /// this is the Dart SDK release that introduced it.
  /// To learn more, check out the [DartKeywords] docs.
  ///
  /// [language version]: https://dart.dev/to/language-version
  @useResult
  LanguageVersion get introducedVersion;
}

/// Where a [DartKeyword] can be used as an identifier,
/// such as the name of a variable, type, or import prefix.
///
/// A keyword's category reflects the strictest restriction that
/// the Dart language specification or any Dart implementation
/// placed on it in a language version,
/// not counting features that required an experiment flag.
///
/// A keyword's category can change between language versions.
/// For example, `async` was [contextual] until Dart 2.4,
/// when it became [never].
///
/// To learn more about Dart's keywords,
/// check out the [keywords table][] on dart.dev.
///
/// [keywords table]: https://dart.dev/language/keywords
enum DartKeywordReserveType {
  /// A built-in identifier, which can be used as most identifiers,
  /// but not as the name of a type, type parameter, or extension,
  /// or as an import prefix.
  ///
  /// For example, `required` can name a variable but not a class.
  /// Other examples include `abstract` and `extension`.
  builtInIdentifier,

  /// A keyword that can't be used as an identifier in
  /// the contexts where it has special meaning,
  /// but can be used as one everywhere else.
  ///
  /// For example:
  ///
  /// - `await` and `yield` can't be used as identifiers in
  ///   a function body marked `async`, `async*`, or `sync*`.
  /// - `when` can't be used as an identifier in a pattern.
  /// - `on` can't be used as the name of an extension or
  ///   to start a statement directly after a `catch` or `on` clause.
  /// - `type` can't be used as the name of an extension.
  contextual,

  /// A reserved word, which can't be used as an identifier anywhere.
  ///
  /// Examples include `class`, `if`, and `true`.
  reserved,

  /// A keyword that is never reserved,
  /// so it can be used as an identifier anywhere.
  ///
  /// Such a keyword only has special meaning in specific positions,
  /// such as `show` in an import directive.
  /// Other examples include `async`, `hide`, and `sealed`.
  never,
}

/// This package's implementation of [DartKeyword].
///
/// Each instance is an entry in the keyword data that
/// [DartKeywords.forVersion] filters by language version.
/// Unlike the public interface, an entry also records
/// the language versions it applies to,
/// from [appliesFromVersion] until [removedOrReplacedVersion].
@internal
final class InternalDartKeyword implements DartKeyword {
  @override
  final String name;
  @override
  final DartKeywordReserveType reserveType;
  @override
  final List<Uri> documentationLinks;
  @override
  final LanguageVersion introducedVersion;

  /// The language version from which this entry applies.
  ///
  /// This is [introducedVersion], unless this entry replaced
  /// an earlier entry for the same keyword,
  /// in which case it's that entry's [removedOrReplacedVersion].
  @useResult
  final LanguageVersion appliesFromVersion;

  /// The language version in which this entry stopped applying,
  /// or `null` if it still applies.
  ///
  /// When non-null, this entry describes its keyword from
  /// [appliesFromVersion] up to, but not including, this version.
  /// From this version on, either the keyword was removed from the language,
  /// as `native` was in Dart 2.15,
  /// or another entry describes it with a different [reserveType],
  /// as `async` has since Dart 2.4.
  @useResult
  final LanguageVersion? removedOrReplacedVersion;

  /// Creates an entry for the keyword [name] that applies from
  /// [appliesFromVersion], or [introducedVersion] if not specified,
  /// until [removedOrReplacedVersion], if specified.
  InternalDartKeyword({
    required this.name,
    required this.reserveType,
    required this.introducedVersion,
    LanguageVersion? appliesFromVersion,
    List<Uri> documentationLinks = const [],
    this.removedOrReplacedVersion,
  }) : appliesFromVersion = appliesFromVersion ?? introducedVersion,
       documentationLinks = List.unmodifiableOf(documentationLinks);

  /// Whether this entry applies to Dart code at [languageVersion].
  ///
  /// An entry applies from [appliesFromVersion] up to,
  /// but not including, [removedOrReplacedVersion], if specified.
  @useResult
  bool appliesTo(LanguageVersion languageVersion) =>
      appliesFromVersion <= languageVersion &&
      switch (removedOrReplacedVersion) {
        null => true,
        final removedVersion => languageVersion < removedVersion,
      };

  @override
  String toString() =>
      'Keyword('
      'name: $name, '
      'reserveType: $reserveType, '
      'introducedVersion: $introducedVersion)';
}
