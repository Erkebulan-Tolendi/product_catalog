import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/constant/constants.dart';
import 'package:product_catalog/src/core/constant/localization/translations/app_localizations.g.dart';

class ErrorImageWidget extends StatelessWidget {
  const ErrorImageWidget({super.key, this.height, this.width, this.showLocalImage = false});
  final double? height;
  final double? width;
  final bool showLocalImage;

  @override
  Widget build(BuildContext context) {
    if (showLocalImage) {
      return const SizedBox();
      // return Image.asset(
      //   context.theme.when<String>(
      //     light: () => Assets.images.png.avatarLight.path,
      //     dark: () => Assets.images.png.avatarDark.path,
      //   ),
      //   fit: BoxFit.cover,
      //   height: height,
      //   width: width ?? double.infinity,
      // );
    } else {
      return Image.network(
        $notFoundImage,
        fit: BoxFit.cover,
        height: height,
        width: width ?? double.infinity,
        // loadingBuilder: ImageUtil.loadingBuilder,
        errorBuilder: (context, exception, stackTrace) => SizedBox(
          height: height,
          width: width ?? double.infinity,
          child: Center(child: Text(AppLocalizations.of(context)!.imageError)),
        ),
      );
    }
  }
}
