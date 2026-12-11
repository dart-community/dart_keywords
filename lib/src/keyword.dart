/// @docImport 'keywords_by_version.dart';
library;

import 'package:language_version/language_version.dart';
import 'package:meta/meta.dart';

/// A keyword of the Dart language.
///
/// Some keywords are reserved words that can never be used as identifiers,
/// while others only have special meaning in certain contexts.
/// The [reserveType] describes which restrictions apply.
///
/// To get a keyword, look it up by name with [DartKeywords.byName],
/// or list every keyword with [DartKeywords.allKeywords].
abstract final class DartKeyword {
  /// The keyword exactly as written in Dart code,
  /// such as `class`, `async`, or `Function`.
  @useResult
  String get name;

  /// Whether and where this keyword can be used as an identifier.
  ///
  /// For example, `class` is [DartKeywordReserveType.reserved],
  /// so it can't be used as an identifier anywhere,
  /// while `async` is [DartKeywordReserveType.contextual].
  @useResult
  DartKeywordReserveType get reserveType;

  /// Links to documentation and other authoritative resources
  /// about this keyword, such as its page on dart.dev.
  ///
  /// A keyword with multiple uses,
  /// such as `final` for both variables and classes,
  /// might have a link for each.
  /// If no documentation is available, the list is empty.
  @useResult
  List<Uri> get documentationLinks;

  /// The Dart [language version][] that introduced this keyword.
  ///
  /// [language version]: https://dart.dev/to/language-version
  @useResult
  LanguageVersion get introducedVersion;
}

/// The ways a [DartKeyword] can restrict its use as an identifier.
///
/// To learn more, check out the [keywords documentation][] on dart.dev.
///
/// [keywords documentation]: https://dart.dev/language/keywords
enum DartKeywordReserveType {
  /// A built-in identifier, which can be used as an identifier except as
  /// the name of a type, type parameter, extension, or import prefix.
  ///
  /// Examples include `abstract`, `extension`, and `required`.
  builtInIdentifier,

  /// A contextual keyword,
  /// which only has special meaning in specific contexts and
  /// can otherwise be used as an identifier.
  ///
  /// Examples include `async`, `show`, and `sealed`.
  /// Some, such as `await` and `yield`, can't be used as identifiers in
  /// the contexts where they have meaning,
  /// such as inside a function marked `async`, `async*`, or `sync*`.
  contextual,

  /// A reserved word, which can't be used as an identifier anywhere.
  ///
  /// Examples include `class`, `if`, and `true`.
  reserved,

  /// A keyword that is never reserved,
  /// so it can be used as an identifier anywhere.
  never,
}

/// This package's implementation of [DartKeyword].
///
/// Each instance is an entry in the keyword data that
/// [DartKeywords.forVersion] filters by language version.
/// Unlike the public interface, an entry also records
/// when it stopped applying, with [removedOrReplacedVersion].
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

  /// The language version in which this entry stopped applying,
  /// or `null` if it still applies.
  ///
  /// When non-null, this entry describes its keyword from
  /// [introducedVersion] up to, but not including, this version.
  /// From this version on, either the keyword was removed from the language,
  /// as `native` was in Dart 2.15,
  /// or a separate entry describes it with a different [reserveType].
  @useResult
  final LanguageVersion? removedOrReplacedVersion;

  /// Creates an entry for the keyword [name] that applies from
  /// [introducedVersion] until [removedOrReplacedVersion], if specified.
  InternalDartKeyword({
    required this.name,
    required this.reserveType,
    required this.introducedVersion,
    this.documentationLinks = const [],
    this.removedOrReplacedVersion,
  });

  /// Whether this entry applies to Dart code at [languageVersion].
  ///
  /// An entry applies from [introducedVersion] up to,
  /// but not including, [removedOrReplacedVersion], if specified.
  @useResult
  bool appliesTo(LanguageVersion languageVersion) =>
      introducedVersion <= languageVersion &&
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
