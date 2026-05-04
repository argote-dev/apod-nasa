import 'package:apod_app/components/home/presentation/bloc/events/home_event.dart';
import 'package:apod_app/components/home/presentation/bloc/home_bloc.dart';
import 'package:apod_app/components/home/presentation/provider/home_provider.dart';
import 'package:apod_app/ui/ui.dart' show AppTheme, appRouter;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env');
  final container = ProviderContainer();
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: MainApp(container: container),
    ),
  );
}

class MainApp extends StatelessWidget {
  final ProviderContainer container;
  const MainApp({super.key, required this.container});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeBloc(
            getDailyApodUseCase: container.read(getDailyApodUseCaseProvider),
          )..add(const HomeFetchRequested()),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: appRouter,
        theme: AppTheme().getTheme(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
