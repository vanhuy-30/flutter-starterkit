// Gives the Android and iOS app your own name and ID:
//
//   dart tool/rename_app.dart "Acme Wallet" com.acme.wallet
//
// Run it from the project folder. It can be run again.
import 'dart:io';

/// A name or ID that cannot be used, or a file that is not as expected.
class RenameException implements Exception {
  const RenameException(this.message);

  final String message;

  @override
  String toString() => message;
}

void main(List<String> arguments) {
  if (arguments.length != 2) {
    stderr.writeln(
      'Usage: dart tool/rename_app.dart "App Name" com.company.app',
    );
    exit(64);
  }
  try {
    renameApp(Directory.current, name: arguments[0], id: arguments[1]);
  } on RenameException catch (error) {
    stderr.writeln(error.message);
    exit(64);
  }
  stdout.writeln('Renamed to "${arguments[0]}" (${arguments[1]}).');
}

/// Words that Java or Kotlin do not allow in a package name.
const _reservedWords = {
  'abstract', 'as', 'assert', 'boolean', 'break', 'byte', 'case', 'catch', //
  'char', 'class', 'const', 'continue', 'default', 'do', 'double', 'else',
  'enum', 'extends', 'false', 'final', 'finally', 'float', 'for', 'fun', 'goto',
  'if', 'implements', 'import', 'in', 'instanceof', 'int', 'interface', 'is',
  'long', 'native', 'new', 'null', 'object', 'package', 'private', 'protected',
  'public', 'return', 'short', 'static', 'strictfp', 'super', 'switch',
  'synchronized', 'this', 'throw', 'throws', 'transient', 'true', 'try',
  'typealias', 'typeof', 'val', 'var', 'void', 'volatile', 'when', 'while',
};

/// Android allows no hyphen in an ID and iOS no underscore, so neither is
/// accepted.
void _checkId(String id) {
  final parts = id.split('.');
  final part = RegExp(r'^[a-z][a-z0-9]*$');
  if (parts.length < 2 ||
      !parts.every(part.hasMatch) ||
      parts.any(_reservedWords.contains)) {
    throw RenameException(
      'Invalid ID "$id". Use lowercase letters and digits in two or more '
      'parts, such as com.company.app. A part starts with a letter and is not '
      'a Java or Kotlin keyword.',
    );
  }
}

/// The name goes into Gradle, Xcode, XML, JSON and Dart files as it is.
void _checkName(String name) {
  if (!RegExp(r'^[\p{L}\p{N}]', unicode: true).hasMatch(name) ||
      name != name.trim() ||
      name.contains('//') ||
      name.contains(RegExp('[\'"\\\\\$<>&;{}\\x00-\\x1f]'))) {
    throw RenameException(
      'Invalid name "$name". Start with a letter or digit, and do not use '
      'quotes, backslashes, \$ < > & ; { } or //.',
    );
  }
}

/// Changes the app name and ID of the project in [root].
///
/// Every change is prepared before the first file is written, so a
/// [RenameException] leaves the project as it was.
void renameApp(Directory root, {required String name, required String id}) {
  _checkName(name);
  _checkId(id);

  final changes = <String, String>{};

  String read(String path) {
    final file = File('${root.path}/$path');
    if (changes.containsKey(path)) return changes[path]!;
    if (!file.existsSync()) throw RenameException('Missing file: $path');
    return file.readAsStringSync();
  }

  String find(String path, RegExp pattern) {
    final match = pattern.firstMatch(read(path));
    if (match == null) {
      throw RenameException('Not found in $path: ${pattern.pattern}');
    }
    return match[1]!;
  }

  /// Replaces what is between the first and last group of [pattern].
  void replace(String path, RegExp pattern, String Function(Match) value) {
    find(path, pattern);
    changes[path] = read(path).replaceAllMapped(
      pattern,
      (match) => '${match[1]}${value(match)}${match[match.groupCount]}',
    );
  }

  const gradle = 'android/app/build.gradle';
  final androidId = find(gradle, RegExp(r'applicationId = "([^"]+)"'));
  replace(
    gradle,
    RegExp(r'((?:namespace|applicationId) = ")[^"]*(")'),
    (_) => id,
  );
  // The dev and staging names keep their suffix.
  replace(
    gradle,
    RegExp(r'("app_name", ")[^"]*?((?: \((?:Dev|Staging)\))?")'),
    (_) => name,
  );

  final iosId = find(
    'ios/Runner/Config/Prod-Release.xcconfig',
    RegExp(r'PRODUCT_BUNDLE_IDENTIFIER = ([\w.-]+)'),
  );
  final bundleId = RegExp(
    '(PRODUCT_BUNDLE_IDENTIFIER = )${RegExp.escape(iosId)}'
    r'((?=[.;\r\n]|$))',
  );
  for (final folder in ['ios', 'ios/Runner/Config']) {
    for (final flavor in ['Dev-Debug', 'Stg-Debug', 'Prod-Release']) {
      final path = '$folder/$flavor.xcconfig';
      replace(path, bundleId, (_) => id);
      replace(
        path,
        RegExp(
          r'(DISPLAY_NAME = )[^\r\n]*?((?: \((?:Dev|Staging)\))?(?=\r?$))',
          multiLine: true,
        ),
        (_) => name,
      );
    }
  }

  const project = 'ios/Runner.xcodeproj/project.pbxproj';
  replace(project, bundleId, (_) => id);
  // Quoted in the project file, because a name may contain spaces.
  find(project, RegExp(r'(DISPLAY_NAME) = '));
  changes[project] = read(project).replaceAllMapped(
    RegExp(r'DISPLAY_NAME = [^\n]*?((?: \((?:Dev|Staging)\))?)"?;'),
    (match) => 'DISPLAY_NAME = "$name${match[1]}";',
  );

  replace(
    'ios/Runner/Info.plist',
    RegExp(r'(<key>CFBundleName</key>\s*<string>)[^<]*(</string>)'),
    (_) => name,
  );

  replace(
    'lib/core/configs/constants.dart',
    RegExp("(appName = ')[^']*(')"),
    (_) => name,
  );

  const english = 'assets/translations/en.json';
  final oldName = find(english, RegExp(r'"app_name": "([^"]*)"'));
  final translations = Directory('${root.path}/assets/translations');
  for (final file in translations.listSync().whereType<File>()) {
    final path = 'assets/translations/${file.uri.pathSegments.last}';
    if (!path.endsWith('.json')) continue;
    changes[path] = read(path).replaceAllMapped(
      RegExp(r'("(?:app_name|welcome_message)": ")([^"]*)(")'),
      (match) => '${match[1]}${match[2]!.replaceAll(oldName, name)}${match[3]}',
    );
  }

  const kotlin = 'android/app/src/main/kotlin';
  final oldFolder = '$kotlin/${androidId.replaceAll('.', '/')}';
  final newFolder = '$kotlin/${id.replaceAll('.', '/')}';
  final sources = Directory('${root.path}/$oldFolder');
  if (!sources.existsSync()) {
    throw RenameException('Missing folder: $oldFolder');
  }
  final moved = <String>[];
  for (final file in sources.listSync().whereType<File>()) {
    final fileName = file.uri.pathSegments.last;
    final path = '$oldFolder/$fileName';
    replace(
      path,
      RegExp(r'^(package )[\w.]+((?=\r?$))', multiLine: true),
      (_) => id,
    );
    changes['$newFolder/$fileName'] = changes.remove(path)!;
    moved.add(path);
  }

  if (oldFolder != newFolder) {
    for (final path in moved) {
      File('${root.path}/$path').deleteSync();
    }
    // Removes the old folders that are now empty.
    var folder = sources;
    while (!folder.path.endsWith(kotlin) && folder.listSync().isEmpty) {
      folder.deleteSync();
      folder = folder.parent;
    }
  }
  for (final MapEntry(key: path, value: content) in changes.entries) {
    File('${root.path}/$path')
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(content);
  }
}
