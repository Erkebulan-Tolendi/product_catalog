import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:product_catalog/src/feature/app/router/app_router.dart';
import 'package:product_catalog/src/feature/basket/model/basket_item.dart';
import 'package:product_catalog/src/feature/basket/presentation/widgets/add_remove_widget.dart';
import 'package:product_catalog/src/feature/home/model/product_dto.dart';

@RoutePage()
class ProductDetailPage extends StatefulWidget {
  final ProductDTO product;
  final VoidCallback? onTapAdd;
  final VoidCallback? onTapRemove;
  const ProductDetailPage({super.key, required this.product, this.onTapAdd, this.onTapRemove});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final ValueNotifier<int> _carouselIndex = ValueNotifier(0);

  @override
  void dispose() {
    _carouselIndex.dispose();
    super.dispose();
  }

  void _openDetailImagePage() {
    final imageUrl = widget.product.image;
    if (imageUrl != null && imageUrl.isNotEmpty) {
      context.router.push(DetailImageRoute(images: [imageUrl], initialIndex: _carouselIndex.value));
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = widget.product.image ?? '';
    final hasImage = imageUrl.isNotEmpty;

    return Scaffold(
      appBar: AppBar(),
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverList.list(
              children: [
                if (hasImage)
                  _PDPImageWidget(
                    product: widget.product,
                    carouselIndex: _carouselIndex,

                    openDetail: _openDetailImagePage,
                  ),
                _PDPNamePriceWidget(product: widget.product),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PDPNamePriceWidget extends StatelessWidget {
  const _PDPNamePriceWidget({required this.product});

  final ProductDTO product;

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(16)), color: AppColors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Title
          Text(product.title ?? '', style: context.appTextTheme.titleBold18),

          const SizedBox(height: 8),
          //Price
          Row(
            children: [
              Text('Category : ', style: context.appTextTheme.titleBold18),
              Text(product.category ?? "", style: context.appTextTheme.titleBold18),
            ],
          ),
          const SizedBox(height: 4),
          //Price
          AddRemoveWidget(
            product: BasketItem(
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

          const SizedBox(height: 4),

          //Rate Count
          Row(
            children: [
              Text('Rating : ', style: context.appTextTheme.titleBold18),
              Text(product.rating?.rate.toString() ?? "", style: context.appTextTheme.titleBold18),
              const SizedBox(width: 8),
              Text('Count : ', style: context.appTextTheme.titleBold18),
              Text(product.rating?.count.toString() ?? "", style: context.appTextTheme.titleBold18),
            ],
          ),

          //Desc
          const SizedBox(height: 8),
          Text('Description :', style: context.appTextTheme.bodyMedium16),
          const SizedBox(height: 4),
          Text(product.description ?? '', style: context.appTextTheme.bodyMedium16),
        ],
      ),
    );
  }
}

class _PDPImageWidget extends StatelessWidget {
  _PDPImageWidget({required this.product, required this.carouselIndex, required this.openDetail});

  final ProductDTO product;
  final ValueNotifier<int> carouselIndex;
  final VoidCallback openDetail;

  final _carouselController = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    final imageUrl = product.image ?? '';

    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        color: AppColors.white,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12).copyWith(top: 0),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 330,
                width: double.infinity,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  color: AppColors.backgroundInputGrey,
                ),
              ),
              GestureDetector(
                onTap: openDetail,
                child: CarouselSlider(
                  items: [
                    CachedNetworkImage(
                      imageUrl: imageUrl,
                      height: 330,
                      width: double.infinity,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => Container(color: AppColors.grayLight1),
                      errorWidget: (context, url, error) =>
                          const ColoredBox(color: AppColors.grayLight1, child: Icon(Icons.error)),
                    ),
                  ],
                  carouselController: _carouselController,
                  options: CarouselOptions(
                    height: 330,
                    viewportFraction: 1,
                    onPageChanged: (index, _) => carouselIndex.value = index,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
