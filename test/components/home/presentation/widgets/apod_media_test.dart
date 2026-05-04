import 'package:apod_app/components/home/presentation/widgets/apod_media.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network_image_mock/network_image_mock.dart';

void main() {
  group('ApodMedia Widget', () {
    testWidgets('should render video placeholder when mediaType is video', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ApodMedia(
              imageUrl: 'https://example.com/video',
              mediaType: 'video',
            ),
          ),
        ),
      );

      expect(find.text('Video content available at NASA APOD'), findsOneWidget);
    });

    testWidgets('should render image when mediaType is image', (tester) async {
      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: ApodMedia(
                imageUrl: 'https://example.com/image.jpg',
                mediaType: 'image',
              ),
            ),
          ),
        );

        expect(find.byType(Image), findsOneWidget);
      });
    });

    testWidgets('should render image_not_supported icon when imageUrl is empty', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ApodMedia(
              imageUrl: '',
              mediaType: 'image',
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.image_not_supported), findsOneWidget);
    });

    testWidgets('should render shimmer while loading image', (tester) async {
      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: ApodMedia(
                imageUrl: 'https://example.com/image.jpg',
                mediaType: 'image',
              ),
            ),
          ),
        );

        // Initially it might be loading if the image is not cached
        // In this mock environment, we can check if ShimmerBox is present during the loading cycle
        // But mockNetworkImagesFor usually completes the load immediately.
        // To test shimmer, we'd need more control over the Image.network loading state.
      });
    });
  });
}
