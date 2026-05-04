import 'package:apod_app/common/environment/environment.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Environment should return values from dotenv', () async {
    dotenv.loadFromString(envString: 'BASE_URL=https://test.com\nAPI_KEY=test_key');
    
    expect(Environment.baseURL, 'https://test.com');
    expect(Environment.apiKey, 'test_key');
  });
}
