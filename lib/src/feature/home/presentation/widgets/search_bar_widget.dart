import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.grayLight1,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: context.localized.searchProducts,
          hintStyle: const TextStyle(color: AppColors.grayMedium1, fontSize: 16),
          prefixIcon: const Icon(Icons.search, color: AppColors.grayMedium1),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onTap: () {
          // Navigate to search page
        },
        readOnly: true,
      ),
    );
  }
}
