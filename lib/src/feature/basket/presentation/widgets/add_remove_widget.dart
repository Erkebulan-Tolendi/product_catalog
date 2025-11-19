import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:product_catalog/src/core/utils/extensions/integer_extension.dart';
import 'package:product_catalog/src/feature/basket/bloc/basket_bloc.dart';
import 'package:product_catalog/src/feature/basket/model/basket_item.dart';

class AddRemoveWidget extends StatelessWidget {
  final BasketItem product;
  const AddRemoveWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: () {
            context.read<BasketBloc>().add(BasketRemoveProduct(product.id));
          },
        ),
        Text((product.price).priceFormat(), style: context.appTextTheme.bodyMedium16),
        IconButton(
          icon: const Icon(Icons.add_circle_outline),
          onPressed: () {
            context.read<BasketBloc>().add(BasketAddProduct(product));
          },
        ),
      ],
    );
  }
}
