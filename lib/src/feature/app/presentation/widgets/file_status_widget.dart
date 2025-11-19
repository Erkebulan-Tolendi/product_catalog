import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

/// Единый виджет для отображения статуса файла (success/error)
class FileStatusWidget extends StatelessWidget {
  final bool isError;
  final String label;
  final Function()? onTap;
  final String? fileName;
  final String? fileExtension;
  final String? fileSize;

  const FileStatusWidget({
    super.key,
    required this.isError,
    required this.label,
    this.onTap,
    this.fileName,
    this.fileExtension,
    this.fileSize,
  });

  @override
  Widget build(BuildContext context) {
    if (isError) {
      return _buildErrorWidget(context);
    } else {
      return _buildSuccessWidget(context);
    }
  }

  Widget _buildErrorWidget(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.error),
        borderRadius: BorderRadius.circular(16),
        color: AppColors.error.withAlpha(1),
      ),
      child: Row(
        children: [
          const Icon(Icons.info, color: AppColors.error, size: 20),
          const Gap(8),
          Expanded(
            child: Text(
              label,
              style: context.appTextTheme.captionMedium11?.copyWith(color: AppColors.error),
            ),
          ),
          if (onTap != null)
            IconButton(
              onPressed: onTap,
              icon: const Icon(Icons.close, color: AppColors.error, size: 16),
            ),
        ],
      ),
    );
  }

  Widget _buildSuccessWidget(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.success),
        borderRadius: BorderRadius.circular(16),
        color: AppColors.primary300.withAlpha(1),
      ),
      child: Row(
        children: [
          const Icon(Icons.document_scanner_rounded, color: AppColors.success, size: 24),
          const Gap(8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName ?? label,
                  style: context.appTextTheme.bodyRegular16,
                  overflow: TextOverflow.ellipsis,
                ),
                if (fileExtension != null && fileSize != null)
                  Text(
                    '${fileExtension!.toUpperCase()} ∙ $fileSize',
                    style: context.appTextTheme.captionMedium11?.copyWith(
                      color: AppColors.primary300,
                    ),
                  ),
              ],
            ),
          ),
          if (onTap != null)
            IconButton(
              onPressed: onTap,
              icon: const Icon(Icons.close, color: AppColors.success, size: 20),
            ),
        ],
      ),
    );
  }
}
