part of 'home_bloc.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeStateInitial extends HomeState {
  const HomeStateInitial();
}

final class HomeStateLoading extends HomeState {
  const HomeStateLoading();
}

final class HomeStateLoaded extends HomeState {
  final List<String> categories;
  final List<ProductDTO> allProducts;
  final List<ProductDTO> filteredProducts;
  final String selectedCategory;
  final String searchQuery;

  const HomeStateLoaded({
    required this.categories,
    required this.allProducts,
    required this.filteredProducts,
    required this.selectedCategory,
    required this.searchQuery,
  });

  HomeStateLoaded copyWith({
    List<String>? categories,
    List<ProductDTO>? allProducts,
    List<ProductDTO>? filteredProducts,
    String? selectedCategory,
    String? searchQuery,
  }) {
    return HomeStateLoaded(
      categories: categories ?? this.categories,
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

final class HomeStateError extends HomeState {
  final String message;
  const HomeStateError({required this.message});
}
