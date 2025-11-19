import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/constant/constants.dart';
import 'package:product_catalog/src/core/presentation/widgets/buttons/custom_material_button.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:product_catalog/src/core/utils/extensions/integer_extension.dart';
import 'package:product_catalog/src/core/utils/extensions/string_extension.dart';
import 'package:product_catalog/src/feature/home/model/product_dto.dart';

class ProductCard extends StatelessWidget {
  final ProductDTO product;
  final VoidCallback? onTap;
  final VoidCallback? onTapAdd;
  final VoidCallback? onTapRemove;
  final double imageSize;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.imageSize = 140,
    this.onTapAdd,
    this.onTapRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.base200,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: imageSize,
                decoration: BoxDecoration(
                  color: AppColors.base300,
                  borderRadius: const BorderRadius.all(Radius.circular(16)),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(16)),
                        child: CachedNetworkImage(
                          imageUrl: product.image.handleImageStringNullable() ?? $notFoundImage,
                          height: imageSize,
                          width: double.infinity,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => Container(color: AppColors.grayLight1),
                          errorWidget: (context, url, error) =>
                              const ColoredBox(color: AppColors.grayLight1, child: Icon(Icons.error)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              SizedBox(
                width: imageSize,
                child: Text(
                  product.title ?? '',
                  style: context.appTextTheme.titleSemiBold16,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const SizedBox(height: 6),

              SizedBox(
                width: imageSize,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        (product.price ?? 0).priceFormat(),
                        style: context.appTextTheme.titleSemiBold18?.copyWith(color: Colors.black),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    CustomMaterialButton(onTap: onTapAdd, child: Icon(Icons.add)),
                    CustomMaterialButton(onTap: onTapAdd, child: Icon(Icons.remove)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // );
}

// }
