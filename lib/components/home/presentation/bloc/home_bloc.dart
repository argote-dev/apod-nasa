import 'package:apod_app/components/home/domain/usecase/get_apod/get_daily_apod_usecase.dart';
import 'package:apod_app/components/home/presentation/bloc/events/home_event.dart';
import 'package:apod_app/components/home/presentation/bloc/states/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetDailyApodUseCase getDailyApodUseCase;

  HomeBloc({required this.getDailyApodUseCase}) : super(const HomeInitial()) {
    on<HomeFetchRequested>(_onFetchRequested);
    on<HomeRefreshRequested>(_onRefreshRequested);
  }

  Future<void> _onFetchRequested(
    HomeFetchRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    await _fetchApod(emit);
  }

  Future<void> _onRefreshRequested(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    // We could emit loading here or just keep the current state while fetching
    emit(const HomeLoading());
    await _fetchApod(emit);
  }

  Future<void> _fetchApod(Emitter<HomeState> emit) async {
    final result = await getDailyApodUseCase.invoke();
    result.when(
      success: (apod) => emit(HomeSuccess(apod)),
      failure: (error) => emit(HomeFailure(error.toString())),
    );
  }
}
