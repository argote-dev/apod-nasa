import 'package:apod_app/components/home/home_routes.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  routes: [
    ...homeRoutes,
  ],
);
