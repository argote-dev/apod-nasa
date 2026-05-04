import 'package:apod_app/components/home/presentation/home_page.dart';
import 'package:apod_app/ui/widgets/full_screen_image_view.dart';
import 'package:go_router/go_router.dart';

final homeRoutes = [
  GoRoute(
    path: '/',
    builder: (context, state) => const HomePage(),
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
];
