/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/temp
  $AssetsImagesTempGen get temp => const $AssetsImagesTempGen();
}

class $AssetsImagesTempGen {
  const $AssetsImagesTempGen();

  /// File path: assets/images/temp/image1.png
  AssetGenImage get image1 => const AssetGenImage('assets/images/temp/image1.png');

  /// File path: assets/images/temp/image2.png
  AssetGenImage get image2 => const AssetGenImage('assets/images/temp/image2.png');

  /// File path: assets/images/temp/image3.png
  AssetGenImage get image3 => const AssetGenImage('assets/images/temp/image3.png');

  /// File path: assets/images/temp/image4.png
  AssetGenImage get image4 => const AssetGenImage('assets/images/temp/image4.png');

  /// File path: assets/images/temp/image5.png
  AssetGenImage get image5 => const AssetGenImage('assets/images/temp/image5.png');

  /// File path: assets/images/temp/image6.png
  AssetGenImage get image6 => const AssetGenImage('assets/images/temp/image6.png');

  /// File path: assets/images/temp/image7.png
  AssetGenImage get image7 => const AssetGenImage('assets/images/temp/image7.png');

  /// File path: assets/images/temp/image8.png
  AssetGenImage get image8 => const AssetGenImage('assets/images/temp/image8.png');

  /// List of all assets
  List<AssetGenImage> get values => [image1, image2, image3, image4, image5, image6, image7, image8];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
