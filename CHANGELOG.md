## 0.1.1-wip

- Require Dart 3.10 or later.
- Support keyword lookups through Dart language version 3.14.
- Require version `^0.1.2` of `package:language_version`.
- Fix `DartKeywords.forVersion` omitting keywords that were later removed,
  such as `native`, from the language versions before their removal.
- Correct the language versions that introduced several keywords:
  - `enum` in Dart 1.0 instead of Dart 1.9.
  - `deferred` in Dart 1.3 instead of Dart 1.6.
  - `yield` in Dart 1.9 instead of Dart 1.0,
    alongside `async`, `await`, and `sync`.
  - `Function` in Dart 1.24 instead of Dart 1.0.
  - `interface` and `mixin` in Dart 2.0
    instead of Dart 1.0 and Dart 2.1, respectively.
  - `extension` in Dart 2.6 instead of Dart 2.7.
- Correct the reserve types of several keywords to reflect
  the strictest restriction that the language specification or
  any Dart implementation placed on them:
  - `async` (since Dart 2.4), `base`, `hide`, `native`, `of`,
    `sealed`, `show`, and `sync` are now `DartKeywordReserveType.never`,
    as they can be used as identifiers anywhere.
  - `type` is now `DartKeywordReserveType.contextual` instead of
    `DartKeywordReserveType.builtInIdentifier`,
    as only the name of an extension can't be `type`.
  - `Function` is `DartKeywordReserveType.never` in Dart 1.24,
    before the spec made it a built-in identifier in Dart 2.0.
- Improve and correct various API docs.

## 0.1.0

- Initial release of the package with support for determining
  keywords supported by a specific Dart language version.
