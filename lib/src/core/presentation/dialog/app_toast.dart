import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

enum AppToastType {
  success(icon: CupertinoIcons.checkmark_alt_circle_fill, color: AppColors.success),
  warning(icon: Icons.warning, color: AppColors.primary300),
  error(icon: CupertinoIcons.exclamationmark_triangle_fill, color: AppColors.error),
  info(icon: Icons.info, color: AppColors.success),
  question(icon: Icons.question_mark, color: AppColors.grayMedium3),
  universal(icon: Icons.favorite, color: AppColors.error);

  const AppToastType({required this.icon, required this.color});

  final IconData icon;
  final Color color;
}

enum AppToastDuration {
  short(milliseconds: 2000),
  long(milliseconds: 4000);

  const AppToastDuration({required this.milliseconds});

  final int milliseconds;
}

class AppToast extends StatelessWidget {
  final String message;
  final AppToastType type;
  final AppToastDuration duration;
  final String? okButtonText;
  final String? cancelButtonText;
  final VoidCallback? onOkButtonPressed;
  final VoidCallback? onCancelButtonPressed;

  const AppToast({
    super.key,
    required this.message,
    this.type = AppToastType.error,
    this.duration = AppToastDuration.short,
    this.okButtonText,
    this.cancelButtonText,
    this.onOkButtonPressed,
    this.onCancelButtonPressed,
  });

  static void show(
    String message, {
    AppToastType type = AppToastType.error,
    AppToastDuration duration = AppToastDuration.short,
    String? okButtonText,
    String? cancelButtonText,
    VoidCallback? onOkButtonPressed,
    VoidCallback? onCancelButtonPressed,
  }) {
    // FToast().removeQueuedCustomToasts();
    FToast().showToast(
      gravity: ToastGravity.TOP,
      positionedToastBuilder: (_, child, _) {
        return Positioned(top: 50.0, left: 0, right: 0, child: child);
      },
      toastDuration: Duration(milliseconds: duration.milliseconds),
      child: AppToast(
        message: message,
        type: type,
        duration: duration,
        okButtonText: okButtonText,
        cancelButtonText: cancelButtonText,
        onOkButtonPressed: () {
          onOkButtonPressed?.call();
          FToast().removeQueuedCustomToasts();
        },
        onCancelButtonPressed: () {
          onCancelButtonPressed?.call();
          FToast().removeQueuedCustomToasts();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(100.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Gap(8.0),
          Row(
            children: [
              IconContainer(type.icon, color: type.color, size: 24.0),
              const Gap(12.0),
              Expanded(
                child: Text(
                  message,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: context.appTextTheme.titleSemiBold14?.copyWith(),
                ),
              ),
            ],
          ),
          if (okButtonText != null || cancelButtonText != null) ...[
            const Gap(16.0),
            const Divider(color: AppColors.grayDeep2, height: 1.0, thickness: 1.0),
            const Gap(8.0),
            Row(
              children: [
                if (cancelButtonText != null)
                  Expanded(
                    child: TextButton(
                      onPressed: onCancelButtonPressed,
                      child: Text(
                        cancelButtonText!,
                        style: context.appTextTheme.bodyMedium14?.copyWith(
                          color: AppColors.textPrimaryInverted,
                        ),
                      ),
                    ),
                  ),
                if (okButtonText != null && cancelButtonText != null) const Gap(8.0),
                if (okButtonText != null)
                  Expanded(
                    child: TextButton(
                      onPressed: onOkButtonPressed,
                      child: Text(
                        okButtonText!,
                        style: context.appTextTheme.bodyMedium14?.copyWith(
                          color: AppColors.primaryGreen,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const Gap(12.0),
          ] else
            const Gap(8.0),
        ],
      ),
    );
  }
}
