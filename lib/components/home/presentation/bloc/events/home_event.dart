sealed class HomeEvent {
  const HomeEvent();
}

final class HomeFetchRequested extends HomeEvent {
  const HomeFetchRequested();
}

final class HomeRefreshRequested extends HomeEvent {
  const HomeRefreshRequested();
}
