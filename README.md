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

Use `DartKeywords` from `package:dart_keywords/dart_keywords.dart`
to look up a keyword with `byName` or iterate over `allKeywords`
at a specific language version.

Each `DartKeyword` records its name and when it was introduced.
Its `kind` is a `DartKeywordKind` that describes where, if anywhere,
you can use the keyword as an identifier.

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

  // Print the name of each keyword.
  for (final keyword in dart3Keywords.allKeywords) {
    print(keyword.name);
  }
}
```

This package supports every language version from
`DartKeywords.earliestSupportedLanguageVersion` through
`DartKeywords.latestSupportedLanguageVersion`,
even if no Dart SDK was released with that version number.
Each `DartKeywords` instance retains the requested `languageVersion`
and uses it for equality and hashing.
For example, the results for `2.19` and `2.99` are unequal
even though they have the same keyword names and kinds.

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
use the `DartKeywords.byName` instance method.
It returns a `DartKeyword` if the name matches a keyword exactly,
or `null` otherwise.
For example, `byName('class')` finds a keyword,
while `byName('Class')` and `byName(' class ')` return `null`.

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

If the version might be newer than this package supports,
you can fall back to the latest keywords it knows about.
They won't reflect any keyword changes in the newer version.

```dart
final keywords = DartKeywords.forVersionOrNull(version) ?? DartKeywords.latest;
```

### Find out if a keyword can be used as an identifier

Look up a keyword with `byName` and check its `kind` to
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

A keyword's `kind` can change while its `introducedVersion` stays the same.
For example, `async` was introduced in Dart 1.9 as a `contextual` keyword
and became `unrestricted` in Dart 2.4.

### Get documentation links to learn more about a keyword

To find documentation about a keyword, iterate over its `documentationLinks`.
For example, `final` has separate links for variables and classes.

```dart
import 'package:dart_keywords/dart_keywords.dart';

void main() {
  final keyword = DartKeywords.latest.byName('final');
  if (keyword == null) return;

  for (final link in keyword.documentationLinks) {
    print(link);
  }
}
```
