import 'package:apod_app/components/home/presentation/bloc/events/home_event.dart';
import 'package:apod_app/components/home/presentation/bloc/home_bloc.dart';
import 'package:apod_app/components/home/presentation/home_screen.dart';
import 'package:apod_app/components/home/presentation/provider/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return BlocProvider(
      create: (context) => HomeBloc(
        getDailyApodUseCase: ref.read(getDailyApodUseCaseProvider),
      )..add(const HomeFetchRequested()),
      child: const HomeScreen(),
    );
  }
}
