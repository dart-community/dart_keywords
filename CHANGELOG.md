## 0.2.0-wip

- Support Dart language version 3.15,
  which has the same keywords as Dart 3.14.
  `DartKeywords.latestSupportedLanguageVersion` is now 3.15.
- Add `DartKeywords.forVersionOrNull` to look up keywords by language version.
  It returns `null` for versions outside the supported range.
- Include the requested language version and the supported range in
  the `ArgumentError` thrown by `DartKeywords.forVersion`.
- `DartKeywords` now uses `languageVersion` for equality and hashing.
  Instances for the same language version compare equal and
  can be used interchangeably as map keys.
- `DartKeyword` now uses `name`, `kind`, and `introducedVersion` for
  equality and hashing. Differences in `documentationLinks` are ignored.
- `DartKeywords.toString()` now includes the requested language version.
  `DartKeyword.toString()` now uses the public type name and
  the unqualified kind name, such as `unrestricted`.
- Replace the `DartKeywords.forLatest()` factory constructor with
  the `DartKeywords.latest` static field.
- Rename `DartKeywordReserveType` to `DartKeywordKind` and
  `DartKeyword.reserveType` to `DartKeyword.kind`.
  The enum value `DartKeywordReserveType.never` is now
  `DartKeywordKind.unrestricted`.
  If you store enum values by name, update `never` to `unrestricted`.
  The restrictions on each keyword are unchanged.
- Change the order of the `DartKeywordKind` values and
  document that their order isn't guaranteed.
  Avoid relying on a value's `index` or its position in
  `DartKeywordKind.values`.
- `DartKeywords.allKeywords` now returns an `Iterable<DartKeyword>`
  instead of a `List<DartKeyword>`.
  If you need a list, use `keywords.allKeywords.toList()`.
- `DartKeywords.allKeywords` now guarantees alphabetical order by name,
  ignoring case. This places `while` before `with`.
- `DartKeyword.documentationLinks` now returns an `Iterable<Uri>`
  instead of a `List<Uri>`.
- Remove `DartKeywords.supportsKeyword`.
  Use `keywords.byName(name) != null` to check if a name is a keyword.
- `DartKeywords.byName` now matches names exactly, as Dart does,
  instead of ignoring case and surrounding whitespace.
  For example, `byName('function')` now returns `null`
  instead of the `Function` keyword.
- Require Dart 3.13 or later.
- Require version `^1.0.0` of `package:language_version`.
- Require version `^1.17.0` of `package:meta`.

## 0.1.1

- Support Dart language versions 3.11 through 3.14,
  which have the same keywords as Dart 3.10.
  `DartKeywords.latestSupportedLanguageVersion` is now 3.14.
- Correct the `DartKeywordReserveType` of several keywords that
  were reported as more restricted than they are,
  including two whose reserve type now depends on the language version:
  - `base`, `hide`, `of`, `sealed`, `show`, and `sync` are
    `never` instead of `contextual`,
    as they can be used as identifiers anywhere.
  - `type` is `contextual` instead of `builtInIdentifier`,
    as it can be used as any identifier except the name of an extension.
  - `async` is `never` instead of `contextual` from Dart 2.4,
    when it became usable as an identifier anywhere.
  - `Function` is `never` instead of `builtInIdentifier` in Dart 1.24,
    as it didn't become a built-in identifier until Dart 2.0.
- Correct the `introducedVersion` of several keywords,
  which also changes the language versions that include them:
  - `enum` in Dart 1.0 instead of 1.9,
    as it was reserved ahead of enums.
  - `deferred` in Dart 1.3 instead of 1.6,
    as it was reserved ahead of deferred loading.
  - `yield` in Dart 1.9 instead of 1.0,
    alongside `async`, `await`, and `sync`.
  - `Function` in Dart 1.24 instead of 1.0,
    alongside the function type syntax.
  - `interface` in Dart 2.0 instead of 1.0,
    as Dart 2.0 reserved it ahead of interface classes in Dart 3.0.
  - `mixin` in Dart 2.0 instead of 2.1,
    as it was reserved ahead of mixin declarations.
  - `extension` in Dart 2.6 instead of 2.7,
    as Dart 2.6 enabled extension methods by default as a preview.
- Fix `native` missing from every language version.
  It's now a keyword, with a reserve type of `never`,
  in language versions before Dart 2.15, which removed it.
- Fix the documentation link of `late`, which led to the docs for `is`,
  and update the links of `final` and `Function`.
- Expand and correct the API docs, including
  how the package describes language versions before Dart 2.8,
  which introduced language versioning.
- Require Dart 3.10 or later.
- Require version `^0.1.2` of `package:language_version`.

## 0.1.0

- Initial release of the package with support for determining
  keywords supported by a specific Dart language version.
