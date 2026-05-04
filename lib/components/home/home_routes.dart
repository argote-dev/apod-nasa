import 'package:flutter/material.dart';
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
        pageBuilder: (context, state) {
          final imageUrl = state.uri.queryParameters['url'] ?? '';
          return CustomTransitionPage(
            key: state.pageKey,
            child: FullScreenImageView(imageUrl: imageUrl),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          );
        },
      ),
    ],
  ),
];
