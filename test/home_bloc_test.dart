import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:product_catalog/src/feature/home/bloc/home_bloc.dart';
import 'package:product_catalog/src/feature/home/data/home_repository.dart';
import 'package:product_catalog/src/feature/home/model/product_dto.dart';

class MockHomeRepository extends Mock implements IHomeRepository {}

void main() {
  late HomeBloc homeBloc;
  late MockHomeRepository mockRepository;

  final sampleProducts = [
    ProductDTO(id: 1, title: 'Product A', category: 'cat1', price: 100),
    ProductDTO(id: 2, title: 'Product B', category: 'cat2', price: 200),
  ];

  final sampleCategories = ['cat1', 'cat2'];

  setUp(() {
    mockRepository = MockHomeRepository();
    homeBloc = HomeBloc(repository: mockRepository);
  });

  tearDown(() {
    homeBloc.close();
  });

  group('HomeBloc', () {
    test('initial state is HomeStateInitial', () {
      expect(homeBloc.state, const HomeStateInitial());
    });

    blocTest<HomeBloc, HomeState>(
      'emits [Loading, Loaded] when HomeLoadInitialData is added',
      build: () {
        when(() => mockRepository.getProducts()).thenAnswer((_) async => sampleProducts);
        when(() => mockRepository.getCategories()).thenAnswer((_) async => sampleCategories);
        return homeBloc;
      },
      act: (bloc) => bloc.add(const HomeLoadInitialData()),
      expect: () => [
        const HomeStateLoading(),
        HomeStateLoaded(
          categories: sampleCategories,
          allProducts: sampleProducts,
          filteredProducts: sampleProducts,
          selectedCategory: 'all',
          searchQuery: '',
        ),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'filters products by category',
      build: () {
        when(() => mockRepository.getProducts()).thenAnswer((_) async => sampleProducts);
        when(() => mockRepository.getCategories()).thenAnswer((_) async => sampleCategories);
        return homeBloc;
      },
      act: (bloc) async {
        bloc.add(const HomeLoadInitialData());
        await Future.delayed(Duration.zero);
        bloc.add(HomeCategoryChanged('cat1'));
      },
      expect: () => [
        const HomeStateLoading(),
        HomeStateLoaded(
          categories: sampleCategories,
          allProducts: sampleProducts,
          filteredProducts: sampleProducts,
          selectedCategory: 'all',
          searchQuery: '',
        ),
        HomeStateLoaded(
          categories: sampleCategories,
          allProducts: sampleProducts,
          filteredProducts: [sampleProducts[0]], 
          selectedCategory: 'cat1',
          searchQuery: '',
        ),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'filters products by search query',
      build: () {
        when(() => mockRepository.getProducts()).thenAnswer((_) async => sampleProducts);
        when(() => mockRepository.getCategories()).thenAnswer((_) async => sampleCategories);
        return homeBloc;
      },
      act: (bloc) async {
        bloc.add(const HomeLoadInitialData());
        await Future.delayed(Duration.zero);
        bloc.add(HomeSearchQueryChanged('B'));
      },
      expect: () => [
        const HomeStateLoading(),
        HomeStateLoaded(
          categories: sampleCategories,
          allProducts: sampleProducts,
          filteredProducts: sampleProducts,
          selectedCategory: 'all',
          searchQuery: '',
        ),
        HomeStateLoaded(
          categories: sampleCategories,
          allProducts: sampleProducts,
          filteredProducts: [sampleProducts[1]],
          selectedCategory: 'all',
          searchQuery: 'B',
        ),
      ],
    );


  });
}
