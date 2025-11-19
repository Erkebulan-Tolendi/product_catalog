import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_catalog/src/core/presentation/widgets/scroll/pull_to_refresh_widgets.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:product_catalog/src/core/utils/extensions/integer_extension.dart';
import 'package:product_catalog/src/feature/app/router/app_router.dart';
import 'package:product_catalog/src/feature/basket/bloc/basket_bloc.dart';
import 'package:product_catalog/src/feature/basket/presentation/widgets/basket_item_widget.dart';
import 'package:product_catalog/src/feature/home/model/product_dto.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

@RoutePage()
class BasketPage extends StatefulWidget {
  const BasketPage({super.key});

  @override
  State<BasketPage> createState() => _BasketPageState();
}

class _BasketPageState extends State<BasketPage> {
  final RefreshController _refreshController = RefreshController();

  void _onRefresh() {
    context.read<BasketBloc>().add(BasketLoad());
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text("Basket")),
        body: BlocBuilder<BasketBloc, BasketState>(
          builder: (context, state) {
            if (state is BasketStateLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is BasketStateLoaded) {
              if (state.allProducts.isEmpty) {
                return Center(child: Text("Basket is empty", style: context.appTextTheme.bodyMedium18));
              }

              return SmartRefresher(
                controller: _refreshController,
                header: const RefreshClassicHeader(),
                enablePullDown: true,
                onRefresh: _onRefresh,
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.allProducts.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final product = state.allProducts[index];
                    return GestureDetector(
                      onTap: () => context.router.push(
                        ProductDetailRoute(
                          product: ProductDTO(
                            id: product.id,
                            title: product.title,
                            price: product.price,
                            description: product.description,
                            category: product.category,
                            image: product.image,
                            rating: RatingDTO(rate: product.ratingRate, count: product.ratingCount),
                          ),
                        ),
                      ),
                      child: BasketItemWidget(product: product),
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),

        floatingActionButton: BlocBuilder<BasketBloc, BasketState>(
          builder: (context, state) {
            if (state is BasketStateLoaded && state.allProducts.isNotEmpty) {
              final total = state.allProducts.fold<double>(0, (sum, item) => sum + (item.price * item.quantity));

              return FloatingActionButton.extended(
                backgroundColor: AppColors.base300,
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart_checkout),
                label: Text("Total: ${total.priceFormat()}", style: context.appTextTheme.bodyMedium16),
              );
            }
            return const SizedBox.shrink();
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterFloat,
      ),
    );
  }
}
