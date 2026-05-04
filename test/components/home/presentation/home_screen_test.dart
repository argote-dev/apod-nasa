import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/components/home/presentation/home_screen.dart';
import 'package:apod_app/components/home/presentation/bloc/home_bloc.dart';
import 'package:apod_app/components/home/presentation/bloc/states/home_state.dart';

import 'package:apod_app/components/home/presentation/widgets/home_shimmer_view.dart';
import 'package:apod_app/components/home/presentation/widgets/home_error_view.dart';
import 'package:apod_app/components/home/presentation/widgets/apod_content_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:network_image_mock/network_image_mock.dart';

import '../../../helpers/test_helpers.mocks.dart';

void main() {
  late MockHomeBloc mockHomeBloc;

  setUp(() {
    mockHomeBloc = MockHomeBloc();
    
    // Provide dummy value for HomeState
    provideDummy<HomeState>(const HomeInitial());
    // Stub stream to avoid null errors in BlocBuilder
    when(mockHomeBloc.stream).thenAnswer((_) => const Stream.empty());
    // Stub state for initial render
    when(mockHomeBloc.state).thenReturn(const HomeInitial());
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: BlocProvider<HomeBloc>.value(
        value: mockHomeBloc,
        child: const HomeScreen(),
      ),
    );
  }

  group('HomeScreen Widget', () {
    testWidgets('renders HomeShimmerView when state is HomeLoading', (tester) async {
      when(mockHomeBloc.state).thenReturn(const HomeLoading());

      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.byType(HomeShimmerView), findsOneWidget);
    });

    testWidgets('renders HomeErrorView when state is HomeFailure', (tester) async {
      when(mockHomeBloc.state).thenReturn(const HomeFailure('Error message'));

      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.byType(HomeErrorView), findsOneWidget);
      expect(find.text('Error: Error message'), findsOneWidget);
    });

    testWidgets('renders ApodContentView when state is HomeSuccess', (tester) async {
      final tApod = Apod(
        title: 'Test Title',
        imageUrl: 'https://example.com/image.jpg',
        copyright: '',
        date: '',
        explanation: 'Test Explanation',
        mediaType: 'image',
        thumbailUrl: 'https://example.com/image.jpg',
      );
      when(mockHomeBloc.state).thenReturn(HomeSuccess(tApod));

      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(createWidgetUnderTest());
        expect(find.byType(ApodContentView), findsOneWidget);
        expect(find.text('Test Title'), findsOneWidget);
      });
    });
  });
}
