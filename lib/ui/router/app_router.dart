import 'package:apod_app/components/home/home.dart' show HomeScreen;
import 'package:apod_app/ui/widgets/full_screen_image_view.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'image',
          builder: (context, state) {
            final imageUrl = state.uri.queryParameters['url'] ?? '';
            return FullScreenImageView(imageUrl: imageUrl);
          },
        ),
      ],
    ),
  ],
);
