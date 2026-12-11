## 0.1.1-wip

- Require Dart 3.10 or later.
- Support keyword lookups through Dart language version 3.14.
- Require version `^0.1.2` of `package:language_version`.
- Fix `DartKeywords.forVersion` omitting keywords that were later removed,
  such as `native`, from the language versions before their removal.
- Correct the `yield` keyword to be introduced in Dart 1.9,
  alongside `async`, `await`, and `sync`, instead of Dart 1.0.
- Correct the reserve types of several keywords to
  match what Dart implementations accept:
  - `async` (since Dart 2.4), `base`, `hide`, `native`, `of`,
    `sealed`, `show`, and `sync` are now `DartKeywordReserveType.never`,
    as they can be used as identifiers anywhere.
  - `type` is now `DartKeywordReserveType.contextual` instead of
    `DartKeywordReserveType.builtInIdentifier`,
    as only the name of an extension can't be `type`.
- Improve and correct various API docs.

## 0.1.0

- Initial release of the package with support for determining
  keywords supported by a specific Dart language version.
