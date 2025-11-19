import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/constant/constants.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:product_catalog/src/core/utils/extensions/integer_extension.dart';
import 'package:product_catalog/src/core/utils/extensions/string_extension.dart';
import 'package:product_catalog/src/feature/basket/model/basket_item.dart';
import 'package:product_catalog/src/feature/basket/presentation/widgets/add_remove_widget.dart';

class BasketItemWidget extends StatelessWidget {
  final BasketItem product;

  const BasketItemWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.base200,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: product.image.handleImageStringNullable() ?? $notFoundImage,
                width: 75,
                height: 100,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(color: AppColors.base300),
                errorWidget: (context, url, error) =>
                    const ColoredBox(color: AppColors.base300, child: Icon(Icons.error)),
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: context.appTextTheme.titleSemiBold16,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    (product.price).priceFormat(),
                    style: context.appTextTheme.titleSemiBold18?.copyWith(color: Colors.black),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "count : ${product.quantity.toString()}",
                    style: context.appTextTheme.titleSemiBold16?.copyWith(color: Colors.black),
                  ),
                ],
              ),
            ),
            AddRemoveWidget(product: product),
          ],
        ),
      ),
    );
  }
}
