import 'package:apod_app/components/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:apod_app/components/home/data/datasource/remote/home_remote_datasource_impl.dart';
import 'package:apod_app/components/home/data/repository/home_repository_impl.dart';
import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/components/home/domain/repository/home_repository.dart';
import 'package:apod_app/components/home/domain/usecase/get_apod/get_daily_apod_usecase.dart';
import 'package:apod_app/components/home/domain/usecase/get_apod/get_daily_apod_usecase_imp.dart';
import 'package:apod_app/network/provider/network_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  final router = ref.watch(networkRouterProvider);
  return HomeRemoteDataSourceImpl(router: router);
});

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  final dataSource = ref.watch(homeRemoteDataSourceProvider);
  return HomeRepositoryImpl(remoteDataSource: dataSource);
});

final getDailyApodUseCaseProvider = Provider<GetDailyApodUseCase>((ref) {
  final repository = ref.watch(homeRepositoryProvider);
  return GetDailyApodUseCaseImp(repository: repository);
});

final homeApodProvider = AsyncNotifierProvider<HomeApodNotifier, Apod>(() {
  return HomeApodNotifier();
});

class HomeApodNotifier extends AsyncNotifier<Apod> {
  @override
  Future<Apod> build() async {
    return _fetchApod();
  }

  Future<Apod> _fetchApod() async {
    final useCase = ref.read(getDailyApodUseCaseProvider);
    final result = await useCase.invoke();
    return result.when(
      success: (data) => data,
      failure: (error) => throw error,
    );
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchApod());
  }
}
