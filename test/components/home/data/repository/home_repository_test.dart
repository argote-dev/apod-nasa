import 'package:apod_app/components/home/data/model/apod_response.dart';
import 'package:apod_app/components/home/data/repository/home_repository_impl.dart';
import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/network/model/network_models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helpers/test_helpers.mocks.dart';

void main() {
  late MockHomeRemoteDataSource mockDataSource;
  late HomeRepositoryImpl repository;

  final tApodResponse = ApodResponse(
    title: 'Test Title',
    url: 'https://example.com/image.jpg',
  );

  setUp(() {
    mockDataSource = MockHomeRemoteDataSource();
    repository = HomeRepositoryImpl(remoteDataSource: mockDataSource);
    
    // Providing dummy values for Mockito to handle generic Result type
    provideDummy<Result<ApodResponse>>(Result.success(tApodResponse));
  });

  group('HomeRepositoryImpl', () {
    final tApod = Apod(
      title: 'Test Title',
      imageUrl: 'https://example.com/image.jpg',
      copyright: '',
      date: '',
      explanation: '',
      mediaType: '',
      thumbailUrl: 'https://example.com/image.jpg',
    );

    test('should return Apod when data source returns success', () async {
      // arrange
      when(mockDataSource.getDailyApod())
          .thenAnswer((_) async => Result.success(tApodResponse));

      // act
      final result = await repository.getDailyApod();

      // assert
      expect(result.isSuccess, true);
      result.when(
        success: (data) => expect(data.title, tApod.title),
        failure: (error) => fail('Should not fail'),
      );
      verify(mockDataSource.getDailyApod());
    });

    test('should return failure when data source returns failure', () async {
      // arrange
      final tException = Exception('Data source error');
      when(mockDataSource.getDailyApod())
          .thenAnswer((_) async => Result.failure(tException));

      // act
      final result = await repository.getDailyApod();

      // assert
      expect(result.isFailure, true);
      result.when(
        success: (_) => fail('Should not succeed'),
        failure: (error) => expect(error, tException),
      );
    });
  });
}
