import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/components/home/presentation/bloc/home_bloc.dart';
import 'package:apod_app/components/home/presentation/bloc/events/home_event.dart';
import 'package:apod_app/components/home/presentation/bloc/states/home_state.dart';
import 'package:apod_app/network/model/network_models.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helpers/test_helpers.mocks.dart';

void main() {
  late MockGetDailyApodUseCase mockUseCase;
  late HomeBloc homeBloc;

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
    mockUseCase = MockGetDailyApodUseCase();
    homeBloc = HomeBloc(getDailyApodUseCase: mockUseCase);
    
    // Providing dummy values for Mockito
    provideDummy<Result<Apod>>(Result.success(tApod));
  });

  tearDown(() {
    homeBloc.close();
  });

  group('HomeBloc', () {
    test('initial state should be HomeInitial', () {
      expect(homeBloc.state, isA<HomeInitial>());
    });

    blocTest<HomeBloc, HomeState>(
      'emits [HomeLoading, HomeSuccess] when HomeFetchRequested is successful',
      build: () {
        when(mockUseCase.invoke()).thenAnswer((_) async => Result.success(tApod));
        return homeBloc;
      },
      act: (bloc) => bloc.add(const HomeFetchRequested()),
      expect: () => [
        isA<HomeLoading>(),
        isA<HomeSuccess>().having((s) => s.apod, 'apod', tApod),
      ],
      verify: (_) {
        verify(mockUseCase.invoke());
      },
    );

    blocTest<HomeBloc, HomeState>(
      'emits [HomeLoading, HomeFailure] when HomeFetchRequested fails',
      build: () {
        when(mockUseCase.invoke())
            .thenAnswer((_) async => Result.failure(Exception('Error')));
        return homeBloc;
      },
      act: (bloc) => bloc.add(const HomeFetchRequested()),
      expect: () => [
        isA<HomeLoading>(),
        isA<HomeFailure>().having((s) => s.error, 'error', 'Exception: Error'),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'emits [HomeLoading, HomeSuccess] when HomeRefreshRequested is successful',
      build: () {
        when(mockUseCase.invoke()).thenAnswer((_) async => Result.success(tApod));
        return homeBloc;
      },
      act: (bloc) => bloc.add(const HomeRefreshRequested()),
      expect: () => [
        isA<HomeLoading>(),
        isA<HomeSuccess>().having((s) => s.apod, 'apod', tApod),
      ],
    );
  });
}
