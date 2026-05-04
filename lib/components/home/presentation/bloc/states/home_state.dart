import 'package:apod_app/components/home/domain/model/apod.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeSuccess extends HomeState {
  final Apod apod;
  const HomeSuccess(this.apod);
}

final class HomeFailure extends HomeState {
  final String error;
  const HomeFailure(this.error);
}
