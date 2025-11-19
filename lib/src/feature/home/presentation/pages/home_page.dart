import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:group_button/group_button.dart';
import 'package:product_catalog/src/core/presentation/widgets/scroll/pull_to_refresh_widgets.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:product_catalog/src/feature/app/router/app_router.dart';
import 'package:product_catalog/src/feature/basket/bloc/basket_bloc.dart';
import 'package:product_catalog/src/feature/basket/model/basket_item.dart';
import 'package:product_catalog/src/feature/home/bloc/home_bloc.dart';
import 'package:product_catalog/src/feature/home/presentation/widgets/home_page_shimmer.dart';
import 'package:product_catalog/src/feature/home/presentation/widgets/product_card.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

@RoutePage()
class HomePage extends StatefulWidget implements AutoRouteWrapper {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              HomeBloc(repository: context.repository.homeRepository)..add(const HomeLoadInitialData()),
        ),
      ],
      child: this,
    );
  }
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GroupButtonController _buttonController = GroupButtonController();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    
    super.dispose();
  }

  void _onRefresh() {
    context.read<HomeBloc>().add(const HomeLoadInitialData());
    _refreshController.refreshCompleted();
  }

  final RefreshController _refreshController = RefreshController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            if (state is HomeStateLoaded && _searchController.text != state.searchQuery) {
              _searchController.text = state.searchQuery;
            }
          },
          builder: (context, state) {
            if (state is HomeStateLoading) {
              return const HomePageShimmer();
            }


            if (state is HomeStateError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(context.localized.errorOccurred, style: context.textTheme.titleLarge),
                    const SizedBox(height: 16),
                    Text(state.message, textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => context.read<HomeBloc>().add(const HomeLoadInitialData()),
                      child: Text(context.localized.repeat),
                    ),
                  ],
                ),
              );
            }

            if (state is HomeStateLoaded) {
              final allTypes = ['all', ...state.categories];

              return SmartRefresher(
                controller: _refreshController,
                header: const RefreshClassicHeader(),
                enablePullDown: true,
                onRefresh: _onRefresh,
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: _SearchBarHeader(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Row(
                            children: [
                              // Search Field
                              Expanded(
                                child: Container(
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  child: TextField(
                                    controller: _searchController,
                                    focusNode: _searchFocusNode,
                                    onChanged: (query) {
                                      context.read<HomeBloc>().add(HomeSearchQueryChanged(query));
                                    },
                                    decoration: InputDecoration(
                                      hintText: context.localized.searchByName,
                                      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                                      suffixIcon: IconButton(
                                        icon: Icon(Icons.close, size: 20),
                                        onPressed: () {
                                          if (_searchController.text.isNotEmpty) {
                                            context.read<HomeBloc>().add(const HomeClearSearch());
                                            _searchFocusNode.requestFocus();
                                          }
                                        },
                                      ),
                                      border: InputBorder.none,
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SliverPersistentHeader(
                      pinned: false,
                      floating: true,
                      delegate: _CategoriesHeader(
                        allTypes: allTypes,
                        buttonController: _buttonController,
                        selectedCategory: state.selectedCategory,
                        onCategorySelected: (value) {
                          context.read<HomeBloc>().add(HomeCategoryChanged(value));
                        },
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 16)),

                    state.filteredProducts.isEmpty
                        ? SliverFillRemaining(
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No products found',
                                    style: context.textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : SliverPadding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            sliver: SliverGrid(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1 / 1.3,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 10,
                              ),
                              delegate: SliverChildBuilderDelegate((context, index) {
                                final product = state.filteredProducts[index];
                                return ProductCard(
                                  product: product,
                                  onTapAdd: () {
                                    context.read<BasketBloc>().add(
                                      BasketAddProduct(
                                        BasketItem(
                                          title: product.title ?? "",
                                          id: product.id!,
                                          quantity: 1,
                                          price: product.price ?? 1,
                                          description: product.description ?? "",
                                          category: product.category ?? "",
                                          image: product.image ?? "",
                                          ratingCount: product.rating?.count ?? 1,
                                          ratingRate: product.rating?.rate ?? 1,
                                        ),
                                      ),
                                    );
                                  },
                                  onTapRemove: () {
                                    context.read<BasketBloc>().add(BasketRemoveProduct(product.id ?? 1));
                                  },
                                  onTap: () => context.router.push(
                                    ProductDetailRoute(
                                      product: product,
                                      onTapAdd: () {
                                        context.read<BasketBloc>().add(
                                          BasketAddProduct(
                                            BasketItem(
                                              title: product.title ?? "",
                                              id: product.id!,
                                              quantity: 1,
                                              price: product.price ?? 1,
                                              description: product.description ?? "",
                                              category: product.category ?? "",
                                              image: product.image ?? "",
                                              ratingCount: product.rating?.count ?? 1,
                                              ratingRate: product.rating?.rate ?? 1,
                                            ),
                                          ),
                                        );
                                      },
                                      onTapRemove: () {
                                        context.read<BasketBloc>().add(BasketRemoveProduct(product.id ?? 1));
                                      },
                                    ),
                                  ),
                                );
                              }, childCount: state.filteredProducts.length),
                            ),
                          ),

                    const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  ],
                ),
              );
            }
            
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _SearchBarHeader extends SliverPersistentHeaderDelegate {
  final Widget child;

  _SearchBarHeader({required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(
      height: maxExtent,
      child: Container(color: AppColors.background, alignment: Alignment.center, child: child),
    );
  }

  @override
  double get maxExtent => 60;

  @override
  double get minExtent => 60;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}

class _CategoriesHeader extends SliverPersistentHeaderDelegate {
  final List<String> allTypes;
  final GroupButtonController buttonController;
  final String selectedCategory;
  final Function(String) onCategorySelected;

  _CategoriesHeader({
    required this.allTypes,
    required this.buttonController,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(
      height: maxExtent,
      child: Container(
        color: AppColors.background,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: GroupButton(
            controller: buttonController,
            isRadio: true,
            buttons: allTypes,
            buttonBuilder: (selected, value, context) {
              final isSelected = value == selectedCategory;

              return Container(
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                          colors: AppGradients.linearGradient1,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: isSelected ? null : AppColors.base200,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Text(
                  value,
                  style: isSelected
                      ? context.appTextTheme.bodyMedium14?.copyWith(color: AppColors.white, fontWeight: FontWeight.w600)
                      : context.appTextTheme.bodyMedium14,
                ),
              );
            },
            options: GroupButtonOptions(spacing: 8, runSpacing: 8, mainGroupAlignment: MainGroupAlignment.start),
            onSelected: (value, index, selected) {
              onCategorySelected(value);
            },
          ),
        ),
      ),
    );
  }

  @override
  double get maxExtent => 50;

  @override
  double get minExtent => 50;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => true;
}
