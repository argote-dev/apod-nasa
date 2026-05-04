import 'package:apod_app/components/home/data/datasource/remote/home_remote_datasource_impl.dart';
import 'package:apod_app/components/home/data/model/apod_response.dart';
import 'package:apod_app/network/model/network_models.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../../helpers/test_helpers.mocks.dart';

void main() {
  late MockNetworkRouter mockRouter;
  late HomeRemoteDataSourceImpl dataSource;

  setUp(() async {
    mockRouter = MockNetworkRouter();
    
    // Initialize dotenv for tests (using v6 loadFromString)
    dotenv.loadFromString(envString: 'BASE_URL=https://api.nasa.gov\nAPI_KEY=test_key');
    
    dataSource = HomeRemoteDataSourceImpl(router: mockRouter);
    
    // Providing dummy values for Mockito
    provideDummy<Result<Map<String, dynamic>>>(Result.success({}));
  });

  group('HomeRemoteDataSourceImpl', () {
    final tApodJson = {
      'title': 'Test Title',
      'url': 'https://example.com/image.jpg',
    };
    final tApodResponse = ApodResponse.fromJson(tApodJson);

    test('should return ApodResponse when router returns success', () async {
      // arrange
      when(mockRouter.fetch<Map<String, dynamic>>(any))
          .thenAnswer((_) async => Result.success(tApodJson));

      // act
      final result = await dataSource.getDailyApod();

      // assert
      expect(result.isSuccess, true);
      result.when(
        success: (data) => expect(data.title, tApodResponse.title),
        failure: (error) => fail('Should not fail'),
      );
    });

    test('should return failure when router returns failure', () async {
      // arrange
      final tException = Exception('Network error');
      when(mockRouter.fetch<Map<String, dynamic>>(any))
          .thenAnswer((_) async => Result.failure(tException));

      // act
      final result = await dataSource.getDailyApod();

      // assert
      expect(result.isFailure, true);
      result.when(
        success: (_) => fail('Should not succeed'),
        failure: (error) => expect(error, tException),
      );
    });
  });
}
