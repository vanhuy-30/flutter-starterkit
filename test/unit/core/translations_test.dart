import 'dart:convert';
import 'dart:io';

import 'package:flutter_starter_kit/core/configs/app_languages.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, dynamic> read(String language) {
    final file = File('assets/translations/$language.json');
    return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  }

  final english = read('en');

  for (final language in appLanguages.map((l) => l.locale.languageCode)) {
    test('$language has the same keys and placeholders as English', () {
      final translations = read(language);
      expect(translations.keys, unorderedEquals(english.keys));

      Set<String> placeholders(Object? text) =>
          RegExp(r'\{\w*\}')
              .allMatches('$text')
              .map((match) => match[0]!)
              .toSet();
      for (final key in english.keys) {
        if (english[key] case final Map<String, dynamic> plural) {
          // A missing form would show the English text.
          expect(
            (translations[key] as Map<String, dynamic>).keys,
            containsAll(plural.keys),
            reason: key,
          );
          continue;
        }
        expect(
          placeholders(translations[key]),
          placeholders(english[key]),
          reason: key,
        );
      }
    });
  }

  test('every translation is used, and every used one exists', () {
    final code = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .map((file) => file.readAsStringSync())
        .join('\n');

    final requested = RegExp(r"'(\w+)'\s*\.(?:tr|plural)\(|\btr\(\s*'(\w+)'")
        .allMatches(code)
        .map((match) => match[1] ?? match[2]!)
        .toSet();
    expect(requested.difference(english.keys.toSet()), isEmpty);

    final unused = english.keys.where(
      (key) => !code.contains("'$key'") && !'$english'.contains('{$key}'),
    );
    expect(unused, isEmpty);
  });
}
