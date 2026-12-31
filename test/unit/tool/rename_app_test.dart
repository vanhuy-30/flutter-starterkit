import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../../tool/rename_app.dart';

/// The files of this project that hold the app name or ID, copied so that the
/// test fails when their format changes.
const _sources = [
  'android/app/build.gradle',
  'android/app/src/main/kotlin',
  'ios/Dev-Debug.xcconfig',
  'ios/Stg-Debug.xcconfig',
  'ios/Prod-Release.xcconfig',
  'ios/Runner/Config',
  'ios/Runner/Info.plist',
  'ios/Runner.xcodeproj/project.pbxproj',
  'lib/core/configs/constants.dart',
  'assets/translations',
];

void main() {
  late Directory root;

  String read(String path) => File('${root.path}/$path').readAsStringSync();

  Map<String, String> snapshot() => {
    for (final file in root.listSync(recursive: true).whereType<File>())
      file.path: file.readAsStringSync(),
  };

  setUp(() {
    root = Directory.systemTemp.createTempSync('rename_app');
    for (final source in _sources) {
      final files = FileSystemEntity.isDirectorySync(source)
          ? Directory(source).listSync(recursive: true).whereType<File>()
          : [File(source)];
      for (final file in files) {
        final copy = File('${root.path}/${file.path}');
        copy.parent.createSync(recursive: true);
        file.copySync(copy.path);
      }
    }
  });

  tearDown(() => root.deleteSync(recursive: true));

  test('renames the Android app and moves its activity', () {
    renameApp(root, name: 'Sổ Chi Tiêu', id: 'vn.acme.wallet');

    final gradle = read('android/app/build.gradle');
    expect(gradle, contains('namespace = "vn.acme.wallet"'));
    expect(gradle, contains('applicationId = "vn.acme.wallet"'));
    expect(gradle, contains('"app_name", "Sổ Chi Tiêu (Dev)"'));
    expect(gradle, contains('"app_name", "Sổ Chi Tiêu (Staging)"'));
    expect(gradle, contains('"app_name", "Sổ Chi Tiêu"\n'));
    expect(
      read('android/app/src/main/kotlin/vn/acme/wallet/MainActivity.kt'),
      startsWith('package vn.acme.wallet\n'),
    );
    expect(
      Directory('${root.path}/android/app/src/main/kotlin/com').existsSync(),
      isFalse,
    );
  });

  test('renames the iOS app in the project and the config files', () {
    renameApp(root, name: 'Acme Wallet', id: 'vn.acme.wallet');

    final project = read('ios/Runner.xcodeproj/project.pbxproj');
    expect(project, isNot(contains('com.example')));
    expect(project, isNot(contains('MyApp')));
    expect(project, contains('PRODUCT_BUNDLE_IDENTIFIER = vn.acme.wallet;'));
    expect(project, contains('= vn.acme.wallet.RunnerTests;'));
    expect(project, contains('DISPLAY_NAME = "Acme Wallet (Staging)";'));
    expect(
      read('ios/Runner/Config/Dev-Debug.xcconfig'),
      allOf(
        contains('PRODUCT_BUNDLE_IDENTIFIER = vn.acme.wallet.dev\n'),
        contains('DISPLAY_NAME = Acme Wallet (Dev)'),
      ),
    );
    expect(
      read('ios/Runner/Info.plist'),
      contains('<key>CFBundleName</key>\n\t<string>Acme Wallet</string>'),
    );
  });

  test('renames the app inside Dart code and translations', () {
    renameApp(root, name: 'Acme Wallet', id: 'vn.acme.wallet');

    expect(
      read('lib/core/configs/constants.dart'),
      contains("appName = 'Acme Wallet';"),
    );
    for (final language in ['en', 'vi']) {
      final text = read('assets/translations/$language.json');
      final entries = jsonDecode(text) as Map<String, dynamic>;
      expect(entries['app_name'], 'Acme Wallet');
      expect(entries['welcome_message'], contains('Acme Wallet'));
    }
  });

  test('can rename again', () {
    renameApp(root, name: 'Alpha One', id: 'vn.acme.first');
    renameApp(root, name: 'Beta Two', id: 'vn.acme.second');

    for (final text in snapshot().values) {
      expect(text, isNot(contains('Alpha One')));
      expect(text, isNot(contains('vn.acme.first')));
    }
  });

  test('rejects an ID that Android or iOS would refuse', () {
    final before = snapshot();

    for (final id in [
      'wallet',
      'vn.acme.my-wallet',
      'vn.acme.my_wallet',
      'vn.1acme.wallet',
      'Vn.Acme.Wallet',
      'vn.acme.new',
    ]) {
      expect(
        () => renameApp(root, name: 'Acme', id: id),
        throwsA(isA<RenameException>()),
        reason: id,
      );
    }
    expect(snapshot(), before);
  });

  test('rejects a name that would break a config file', () {
    final before = snapshot();

    for (final name in ['', ' Acme', "Bob's", 'A "B"', r'A$B', 'A//B', '@a']) {
      expect(
        () => renameApp(root, name: name, id: 'vn.acme.wallet'),
        throwsA(isA<RenameException>()),
        reason: name,
      );
    }
    expect(snapshot(), before);
  });

  test('changes nothing when a file is not as expected', () {
    File('${root.path}/lib/core/configs/constants.dart')
        .writeAsStringSync('class AppConstants {}\n');
    final before = snapshot();

    expect(
      () => renameApp(root, name: 'Acme', id: 'vn.acme.wallet'),
      throwsA(isA<RenameException>()),
    );
    expect(snapshot(), before);
  });
}
