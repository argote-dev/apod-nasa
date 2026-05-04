import 'package:apod_app/components/home/data/datasource/remote/path/apod_path.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ApodPath should have correct url', () {
    final path = ApodPath();
    expect(path.url, '/planetary/apod');
  });
}
