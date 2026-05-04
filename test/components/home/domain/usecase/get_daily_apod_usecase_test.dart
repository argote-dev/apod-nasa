import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/components/home/domain/usecase/get_apod/get_daily_apod_usecase_imp.dart';
import 'package:apod_app/network/model/network_models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helpers/test_helpers.mocks.dart';

void main() {
  late MockHomeRepository mockRepository;
  late GetDailyApodUseCaseImp useCase;

  final tApod = Apod(
    title: 'Test Title',
    imageUrl: 'https://example.com/image.jpg',
    copyright: '',
    date: '',
    explanation: '',
    mediaType: '',
    thumbailUrl: 'https://example.com/image.jpg',
  );

  setUp(() {
    mockRepository = MockHomeRepository();
    useCase = GetDailyApodUseCaseImp(repository: mockRepository);
    
    // Providing dummy values for Mockito
    provideDummy<Result<Apod>>(Result.success(tApod));
  });

  group('GetDailyApodUseCaseImp', () {
    test('should return Apod when repository returns success', () async {
      // arrange
      when(mockRepository.getDailyApod())
          .thenAnswer((_) async => Result.success(tApod));

      // act
      final result = await useCase.invoke();

      // assert
      expect(result.isSuccess, true);
      result.when(
        success: (data) => expect(data, tApod),
        failure: (_) => fail('Should not fail'),
      );
      verify(mockRepository.getDailyApod());
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when repository returns failure', () async {
      // arrange
      final tException = Exception('Repository error');
      when(mockRepository.getDailyApod())
          .thenAnswer((_) async => Result.failure(tException));

      // act
      final result = await useCase.invoke();

      // assert
      expect(result.isFailure, true);
      result.when(
        success: (_) => fail('Should not succeed'),
        failure: (error) => expect(error, tException),
      );
    });
  });
}
