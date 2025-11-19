import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_catalog/src/core/rest_client/rest_client.dart';
import 'package:product_catalog/src/feature/home/data/home_repository.dart';
import 'package:product_catalog/src/feature/home/model/product_dto.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({required IHomeRepository repository}) : _repository = repository, super(const HomeStateInitial()) {
    on<HomeLoadInitialData>(_onLoadInitialData);
    on<HomeSearchQueryChanged>(_onSearchQueryChanged);
    on<HomeCategoryChanged>(_onCategoryChanged);
    on<HomeClearSearch>(_onClearSearch);
  }

  final IHomeRepository _repository;

  Future<void> _onLoadInitialData(HomeLoadInitialData event, Emitter<HomeState> emit) async {
    try {
      emit(const HomeStateLoading());
      final products = await _repository.getProducts();
      final categories = await _repository.getCategories();

      emit(
        HomeStateLoaded(
          categories: categories,
          allProducts: products,
          filteredProducts: products,
          selectedCategory: 'all',
          searchQuery: '',
        ),
      );
    } on RestClientException catch (e) {
      emit(HomeStateError(message: e.message));
    } catch (e) {
      emit(HomeStateError(message: e.toString()));
    }
  }

  void _onSearchQueryChanged(HomeSearchQueryChanged event, Emitter<HomeState> emit) async {
    final currentState = state;
    if (currentState is! HomeStateLoaded) return;

    await Future.delayed(const Duration(milliseconds: 400));

    if (state is! HomeStateLoaded) return;

    final filteredProducts = _applyFilters(
      products: currentState.allProducts,
      category: currentState.selectedCategory,
      searchQuery: event.query,
    );

    emit(currentState.copyWith(searchQuery: event.query, filteredProducts: filteredProducts));
  }

  void _onCategoryChanged(HomeCategoryChanged event, Emitter<HomeState> emit) {
    final currentState = state;
    if (currentState is! HomeStateLoaded) return;

    final filteredProducts = _applyFilters(
      products: currentState.allProducts,
      category: event.category,
      searchQuery: currentState.searchQuery,
    );

    emit(currentState.copyWith(selectedCategory: event.category, filteredProducts: filteredProducts));
  }

  void _onClearSearch(HomeClearSearch event, Emitter<HomeState> emit) {
    final currentState = state;
    if (currentState is! HomeStateLoaded) return;

    final filteredProducts = _applyFilters(
      products: currentState.allProducts,
      category: currentState.selectedCategory,
      searchQuery: '',
    );

    emit(currentState.copyWith(searchQuery: '', filteredProducts: filteredProducts));
  }

  List<ProductDTO> _applyFilters({
    required List<ProductDTO> products,
    required String category,
    required String searchQuery,
  }) {
    var filtered = products;

    if (category != 'all') {
      filtered = filtered.where((p) => p.category == category).toList();
    }

    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((p) => p.title!.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    }

    return filtered;
  }
}
