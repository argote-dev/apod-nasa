import 'package:apod_app/network/model/result/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Result', () {
    test('success result should have correct properties', () {
      final result = Result<String>.success('data');
      
      expect(result.isSuccess, true);
      expect(result.isFailure, false);
      
      result.when(
        success: (data) => expect(data, 'data'),
        failure: (_) => fail('Should not be failure'),
      );
    });

    test('failure result should have correct properties', () {
      final exception = Exception('error');
      final result = Result<String>.failure(exception);
      
      expect(result.isSuccess, false);
      expect(result.isFailure, true);
      
      result.when(
        success: (_) => fail('Should not be success'),
        failure: (error) => expect(error, exception),
      );
    });

    test('map should transform success value', () {
      final result = Result<int>.success(10);
      final mapped = result.map((i) => i.toString());
      
      expect(mapped.isSuccess, true);
      mapped.when(
        success: (data) => expect(data, '10'),
        failure: (_) => fail('Should not be failure'),
      );
    });

    test('map should preserve failure', () {
      final exception = Exception('error');
      final result = Result<int>.failure(exception);
      final mapped = result.map((i) => i.toString());
      
      expect(mapped.isFailure, true);
      mapped.when(
        success: (_) => fail('Should not be success'),
        failure: (error) => expect(error, exception),
      );
    });
  });
}
