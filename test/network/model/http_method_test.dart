import 'package:apod_app/network/model/http/http_method.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HttpMethod', () {
    test('name should return correct string', () {
      expect(HttpMethod.get.name, 'GET');
      expect(HttpMethod.post.name, 'POST');
      expect(HttpMethod.put.name, 'PUT');
      expect(HttpMethod.patch.name, 'PATCH');
      expect(HttpMethod.delete.name, 'DELETE');
    });
  });
}
