part of 'home_bloc.dart';

sealed class HomeEvent {
  const HomeEvent();
}

final class HomeLoadInitialData extends HomeEvent {
  const HomeLoadInitialData();
}

final class HomeSearchQueryChanged extends HomeEvent {
  final String query;
  const HomeSearchQueryChanged(this.query);
}

final class HomeCategoryChanged extends HomeEvent {
  final String category;
  const HomeCategoryChanged(this.category);
}

final class HomeClearSearch extends HomeEvent {
  const HomeClearSearch();
}
