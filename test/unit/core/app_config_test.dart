import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_starter_kit/core/configs/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const cases = {
    'dev': Environment.dev,
    'stg': Environment.staging,
    'staging': Environment.staging,
    'prod': Environment.production,
    'production': Environment.production,
  };

  cases.forEach((value, expected) {
    test('ENV=$value selects $expected', () {
      dotenv.loadFromString(envString: 'ENV=$value');
      expect(currentEnvironment, expected);
    });
  });
}
