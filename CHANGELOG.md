## 0.2.0

This release refines the API ahead of a future stable release,
so it includes several breaking changes.
Most code should only need the renames in the following table.

### Breaking changes

#### API migrations

| Before | After |
| --- | --- |
| `DartKeywords.forLatest()` | `DartKeywords.latest` |
| `keywords.supportsKeyword(name)` | `keywords.byName(name) != null` |
| `keyword.reserveType` | `keyword.kind` |
| `DartKeywordReserveType` | `DartKeywordKind` |
| `DartKeywordReserveType.never` | `DartKeywordKind.unrestricted` |

The enum renames don't change where you can use a keyword as an identifier.
If you store enum values by name, update `never` to `unrestricted`.

#### Behavior and type changes

- `DartKeywords.byName` now matches names exactly, as Dart does,
  instead of ignoring case and surrounding whitespace.
  For example, `byName('function')` now returns `null`
  instead of the `Function` keyword.
- `DartKeywords.allKeywords` and `DartKeyword.documentationLinks` now
  return an `Iterable` instead of a `List`.
  If you need a list, call `toList()` on the result.
- The `DartKeywordKind` values are in a different order,
  which isn't guaranteed to stay the same.
  Don't rely on a value's `index` or its position in `values`.
- `DartKeywords` instances for the same language version are now equal,
  so they count as a single set element or map key.

### Added

- Support for Dart language version 3.15,
  which has the same keywords as language version 3.14.
  `DartKeywords.latestSupportedLanguageVersion` is now 3.15,
  and `DartKeywords.latest` targets that version.
- `DartKeywords.forVersionOrNull`, which returns `null` for
  unsupported language versions instead of throwing an `ArgumentError`.

### Changed

- The `introducedVersion` of `type` is now 3.2 instead of 3.3,
  so the keywords for language version 3.2 now include it.
  Dart 3.2 stopped accepting it as the name of an extension,
  ahead of adding extension types in Dart 3.3.
- `DartKeywords.allKeywords` is now guaranteed to be
  in alphabetical order by name, ignoring case.
  Previously, `with` came before `while`.
- `DartKeyword` equality and hashing are now documented as based on
  `name`, `kind`, and `introducedVersion`.
- The `ArgumentError` thrown by `DartKeywords.forVersion` now includes
  the requested language version and the supported range.
- `DartKeywords.toString()` now includes the language version, and
  `DartKeyword.toString()` now uses the public type name and
  the unqualified name of the keyword's kind.
- The API docs now cover more details, such as
  the restriction on methods named `factory` in language version 3.13 or later.

### Requirements

- Dart SDK 3.13 or later.
- Version `^1.0.0` of `package:language_version`.
- Version `^1.17.0` of `package:meta`.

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
