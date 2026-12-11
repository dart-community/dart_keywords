## 0.1.1-wip

- Require Dart 3.10 or later.
- Support keyword lookups through Dart language version 3.14.
- Require version `^0.1.2` of `package:language_version`.
- Fix `DartKeywords.forVersion` omitting keywords that were later removed,
  such as `native`, from the language versions before their removal.
- Improve and correct various API docs.

## 0.1.0

- Initial release of the package with support for determining
  keywords supported by a specific Dart language version.
