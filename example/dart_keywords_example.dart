import 'package:dart_keywords/dart_keywords.dart';
import 'package:language_version/language_version.dart';

void main() {
  final keywordsBeforeDart3 = DartKeywords.forVersion(LanguageVersion(2, 19));
  final keywordsInDart3 = DartKeywords.forVersion(LanguageVersion(3, 0));

  // Check if `sealed` is a keyword at language version 2.19.
  print(keywordsBeforeDart3.byName('sealed') != null); // false

  // Look up `sealed` at language version 3.0 to learn when it was introduced
  // and whether it can be used as an identifier.
  final keyword = keywordsInDart3.byName('sealed');
  if (keyword != null) {
    print(keyword.introducedVersion); // 3.0
    print(keyword.kind); // DartKeywordKind.unrestricted
  }
}
