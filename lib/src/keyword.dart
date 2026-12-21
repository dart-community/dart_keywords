/// @docImport 'keywords_by_version.dart';
library;

import 'package:language_version/language_version.dart';
import 'package:meta/meta.dart';

/// A keyword of the Dart language.
///
/// Not every keyword is reserved.
/// Many can still be used as identifiers in some or all places,
/// as described by their [kind].
///
/// To get a keyword, look it up by name with [DartKeywords.byName],
/// or iterate over all keywords with [DartKeywords.allKeywords].
@immutable
abstract final class DartKeyword {
  /// The keyword exactly as written in Dart code,
  /// such as `class`, `async`, or `Function`.
  @useResult
  String get name;

  /// Where, if anywhere, this keyword can be used as an identifier.
  ///
  /// For example, `class` is [DartKeywordKind.reserved],
  /// so it can't be used as an identifier.
  /// The keyword `show` is [DartKeywordKind.unrestricted],
  /// so it can be used anywhere an identifier is allowed.
  ///
  /// A keyword's kind can change between language versions,
  /// so this reflects the [DartKeywords.languageVersion] of
  /// the [DartKeywords] that provided this keyword.
  @useResult
  DartKeywordKind get kind;

  /// Links to documentation and other authoritative resources
  /// about this keyword, such as its page on dart.dev.
  ///
  /// A keyword with multiple uses,
  /// such as `final` for both variables and classes,
  /// might have a link for each.
  /// If no documentation is available, the iterable is empty.
  ///
  /// The links aren't specific to a language version,
  /// so they can cover uses of the keyword that were added later.
  /// For example, the links for `final` include final classes
  /// even in language versions before 3.0, which introduced them.
  @useResult
  Iterable<Uri> get documentationLinks;

  /// The Dart [language version][] in which [name] first became a keyword.
  ///
  /// This version stays the same if the keyword's [kind] changes.
  /// For example, `async` was introduced in Dart 1.9 and became
  /// [DartKeywordKind.unrestricted] in Dart 2.4.
  ///
  /// A keyword can also predate the feature that uses it.
  /// `mixin` became a keyword in Dart 2.0,
  /// before Dart 2.1 added mixin declarations.
  ///
  /// For a keyword introduced before language versioning existed in Dart 2.8,
  /// this is the Dart SDK release that introduced it.
  /// To learn more, reference the [DartKeywords] documentation.
  ///
  /// [language version]: https://dart.dev/to/language-version
  @useResult
  LanguageVersion get introducedVersion;

  /// Whether [other] is a [DartKeyword] with
  /// the same [name], [kind], and [introducedVersion].
  ///
  /// Keywords from different language versions can be equal,
  /// even if their [documentationLinks] differ.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DartKeyword &&
          name == other.name &&
          kind == other.kind &&
          introducedVersion == other.introducedVersion);

  /// A hash code based on [name], [kind], and [introducedVersion].
  @override
  int get hashCode => Object.hash(name, kind, introducedVersion);

  /// Returns a debug description with this keyword's
  /// [name], [kind], and [introducedVersion].
  @override
  String toString() =>
      'DartKeyword('
      'name: $name, '
      'kind: ${kind.name}, '
      'introducedVersion: $introducedVersion)';
}

/// Where a [DartKeyword] can be used as an identifier,
/// such as the name of a variable, type, or import prefix.
///
/// A keyword's kind reflects the strictest restriction that
/// the Dart language specification or any Dart implementation
/// placed on it in a language version,
/// not counting features that required an experiment flag.
///
/// The kind can change between language versions.
/// For example, `async` was [contextual] until Dart 2.4,
/// when it became [unrestricted].
///
/// The order of the values isn't guaranteed and might change,
/// so don't rely on their [index] or their position in [values].
///
/// To learn more about Dart's keywords,
/// check out the [keywords table][] on dart.dev.
///
/// [keywords table]: https://dart.dev/language/keywords
enum DartKeywordKind {
  /// A keyword that can be used anywhere an identifier is allowed.
  ///
  /// Such a keyword only has special meaning in specific positions,
  /// such as `show` in an import directive.
  /// Other examples include `async`, `hide`, and `sealed`.
  unrestricted,

  /// A keyword that can be used as an identifier except in specific contexts.
  ///
  /// For example:
  ///
  /// - `await` and `yield` can't be used as identifiers in
  ///   a function body marked `async`, `async*`, or `sync*`.
  /// - `when` can't name a pattern variable or
  ///   stand alone as an identifier pattern.
  ///   It can be part of a qualified constant such as `C.when`.
  /// - `on` can't be used as the name of an extension or
  ///   to start a statement directly after a `catch` or `on` clause.
  /// - `type` can't be used as the name of an extension.
  contextual,

  /// A built-in identifier, such as `abstract`, `extension`, or `required`.
  ///
  /// Built-in identifiers can be used in most places,
  /// but they can't name a type, type parameter, or extension,
  /// or serve as an import prefix.
  /// For example, `required` can name a variable but not a class.
  ///
  /// Some built-in identifiers have additional restrictions:
  ///
  /// - `as`, like `when`, can't name a pattern variable or
  ///   stand alone as an identifier pattern.
  /// - `factory` can't name an instance method
  ///   declared without a return type in language version 3.13 or later,
  ///   which treats such a declaration as a factory constructor.
  ///   It can still name one that has a return type,
  ///   such as `void factory() {}`.
  builtInIdentifier,

  /// A reserved word, which can't be used as an identifier anywhere.
  ///
  /// Examples include `class`, `if`, and `true`.
  reserved,
}

/// This package's implementation of [DartKeyword].
///
/// Each instance is an entry in the keyword data that
/// [DartKeywords.forVersion] filters by language version.
/// Unlike the public interface, an entry also records
/// the language versions it applies to,
/// from [appliesFromVersion] until [removedOrReplacedVersion].
@internal
final class InternalDartKeyword extends DartKeyword {
  @override
  final String name;
  @override
  final DartKeywordKind kind;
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
  /// or another entry describes it with a different [kind],
  /// as `async` has since Dart 2.4.
  @useResult
  final LanguageVersion? removedOrReplacedVersion;

  /// Creates an entry for the keyword [name] that applies from
  /// [appliesFromVersion], or [introducedVersion] if not specified,
  /// until [removedOrReplacedVersion], if specified.
  InternalDartKeyword({
    required this.name,
    required this.kind,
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
}
