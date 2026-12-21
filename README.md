A package for determining information about the keywords supported by
Dart at a specific [language version](https://dart.dev/to/language-version).

## Installation

To use `package:dart_keywords` and access its keyword information,
first add it as a dependency in your `pubspec.yaml` file:

```shell
dart pub add dart_keywords
```

If you refer to the `LanguageVersion` type by name,
also add [`package:language_version`][] as a dependency:

```shell
dart pub add language_version
```

[`package:language_version`]: https://pub.dev/packages/language_version

## Usage

The package contains a singular built-in library:

- `package:dart_keywords/dart_keywords.dart`

  Provides the `DartKeywords` type for determining the keywords supported by
  Dart code at a specific language version.
  Keywords are represented as a `DartKeyword` which provides information
  about the keyword's name, ability to be used as an identifier,
  and when support for it was introduced.

### Determine the keywords supported by a language version

To access the keywords supported by a specific Dart language version,
use the `DartKeywords.forVersion` factory constructor.
It throws an `ArgumentError` if the version is outside the supported range.

```dart
import 'package:dart_keywords/dart_keywords.dart';
import 'package:language_version/language_version.dart';

void main() {
  // Get the keywords for language version `3.0`.
  final dart3Keywords = DartKeywords.forVersion(LanguageVersion(3, 0));

  // Print the keyword names in alphabetical order, ignoring case.
  for (final keyword in dart3Keywords.allKeywords) {
    print(keyword.name);
  }
}
```

This package supports every language version from
`DartKeywords.earliestSupportedLanguageVersion` through
`DartKeywords.latestSupportedLanguageVersion`,
even if no Dart SDK was released with that version number.
For example, if you request language version `2.99`,
you get the same keyword names and kinds as in `2.19`,
and the `languageVersion` property is still `2.99`.

If you don't need to target a specific language version,
you can use `DartKeywords.latest` instead.
It provides the keywords for the
latest Dart language version supported by this package.
That version can change when you upgrade the package.

```dart
import 'package:dart_keywords/dart_keywords.dart';

void main() {
  // Get the keywords for the latest language version this package supports.
  final latestKeywords = DartKeywords.latest;

  // Print the name and kind of each keyword.
  for (final keyword in latestKeywords.allKeywords) {
    print('${keyword.name} (${keyword.kind.name})');
  }
}
```

### Check if a name is a keyword

To check if a name is a keyword at a specific language version,
use the `DartKeywords.byName()` instance method.
It returns a `DartKeyword` if the name matches a keyword exactly,
or `null` otherwise.

If you're unsure whether this package supports the language version,
use `DartKeywords.forVersionOrNull` to look it up first.
It returns `null` for unsupported versions, so you can handle that case
separately from a name that isn't a keyword.

```dart
import 'package:dart_keywords/dart_keywords.dart';
import 'package:language_version/language_version.dart';

void main() {
  final version = LanguageVersion(3, 0);
  final keywords = DartKeywords.forVersionOrNull(version);

  if (keywords == null) {
    print('No keyword data for Dart language version $version.');
  } else if (keywords.byName('sealed') != null) {
    print('`sealed` is a keyword in Dart language version $version.');
  } else {
    print('`sealed` is not a keyword in Dart language version $version.');
  }
}
```

### Find out if a keyword can be used as an identifier

Look up a keyword with `byName()` and check its `kind` to
find out where you can use it as an identifier.
The following `switch` expression has no wildcard case,
so Dart reports an error if you leave out a `DartKeywordKind` value.

```dart
import 'package:dart_keywords/dart_keywords.dart';

void main() {
  final keywords = DartKeywords.latest;

  for (final name in ['async', 'await', 'required', 'class']) {
    final keyword = keywords.byName(name);
    if (keyword == null) continue;

    final usage = switch (keyword.kind) {
      .unrestricted => 'allowed anywhere',
      .contextual => 'restricted in certain contexts',
      .builtInIdentifier => 'allowed in most places',
      .reserved => 'never allowed',
    };
    print('As an identifier, `$name` is $usage.');
  }
}
```

| `DartKeywordKind` | Use as an identifier | Examples |
| --- | --- | --- |
| `unrestricted` | Allowed anywhere. | `show`, `sealed` |
| `contextual` | Restricted in specific contexts, such as `await` in an `async` function body. | `await`, `when` |
| `builtInIdentifier` | Allowed in most places. Can't name a type, type parameter, or extension, or serve as an import prefix. | `abstract`, `required` |
| `reserved` | Never allowed. | `class`, `if` |

A keyword's kind can change between language versions.
For example, `async` was `contextual` until Dart 2.4,
when it became `unrestricted`.

### Get documentation links to learn more about a keyword

Keywords might have associated documentation links that link to
official information or guidelines about their usage.
Access these through the `documentationLinks` instance property.

```dart
import 'package:dart_keywords/dart_keywords.dart';

void main() {
  final classKeyword = DartKeywords.latest.byName('class');

  if (classKeyword != null && classKeyword.documentationLinks.isNotEmpty) {
    print('Learn more about `${classKeyword.name}`:');
    for (final link in classKeyword.documentationLinks) {
      print('  - $link');
    }
  }
}
```
