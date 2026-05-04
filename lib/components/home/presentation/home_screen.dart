import 'package:apod_app/components/home/presentation/bloc/events/home_event.dart';
import 'package:apod_app/components/home/presentation/bloc/home_bloc.dart';
import 'package:apod_app/components/home/presentation/bloc/states/home_state.dart';
import 'package:apod_app/components/home/presentation/widgets/apod_content_view.dart';
import 'package:apod_app/components/home/presentation/widgets/home_error_view.dart';
import 'package:apod_app/components/home/presentation/widgets/home_shimmer_view.dart';
import 'package:apod_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () =>
                context.read<HomeBloc>().add(const HomeRefreshRequested()),
          ),
        ],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return switch (state) {
            HomeInitial() || HomeLoading() => const HomeShimmerView(),
            HomeSuccess(apod: final apod) => ApodContentView(apod: apod),
            HomeFailure(error: final error) => HomeErrorView(
              error: error,
              onRetry: () =>
                  context.read<HomeBloc>().add(const HomeRefreshRequested()),
            ),
          };
        },
      ),
    );
  }
}
