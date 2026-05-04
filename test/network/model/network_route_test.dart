import 'package:apod_app/network/definition/path/path.dart';
import 'package:apod_app/network/model/http/http_method.dart';
import 'package:apod_app/network/model/network/network_route.dart';
import 'package:flutter_test/flutter_test.dart';

class TestPath extends Path {
  TestPath() : super(url: '/test');
}

void main() {
  test('NetworkRoute should hold values correctly', () {
    final route = NetworkRoute(
      path: TestPath(),
      method: HttpMethod.get,
      headers: {'header': 'value'},
      query: {'query': 'value'},
      body: {'body': 'value'},
    );

    expect(route.path.url, '/test');
    expect(route.method, HttpMethod.get);
    expect(route.headers?['header'], 'value');
    expect(route.query?['query'], 'value');
    expect(route.body, {'body': 'value'});
  });
}
