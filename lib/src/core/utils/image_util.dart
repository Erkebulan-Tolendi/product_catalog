import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/dialog/app_toast.dart';
import 'package:product_catalog/src/core/presentation/widgets/shimmer/shimmer_box.dart';
import 'package:product_catalog/src/core/utils/extensions/context_extension.dart';
import 'package:permission_handler/permission_handler.dart';

class ImageUtil {
  const ImageUtil._();

  static Future<void> checkCameraPermissionStatus(
    BuildContext context, {
    required Future<void> Function() onSuccess,
  }) async {
    try {
      final PermissionStatus permissionStatus = await Permission.camera.request();

      if (permissionStatus.isGranted || permissionStatus.isLimited) {
        await onSuccess();
        return;
      }

      if (!context.mounted) return;

      AppToast.show(context.localized.allowCameraAccessInSettings);

      await Future.delayed(const Duration(milliseconds: 1500));

      await openAppSettings();

      return;
    } catch (e) {
      rethrow;
    }
  }

  static Future<bool> checkGalleryPermissionStatus(BuildContext context) async {
    try {
      final isAndroid = Platform.isAndroid;

      AndroidDeviceInfo? androidInfo;

      if (isAndroid) {
        androidInfo = await DeviceInfoPlugin().androidInfo;
      }

      final PermissionStatus permissionStatus =
          isAndroid && androidInfo != null && androidInfo.version.sdkInt <= 32
          ? await Permission.storage.request()
          : await Permission.photos.request();

      if (permissionStatus.isGranted || permissionStatus.isLimited) {
        return true;
      } else {
        if (!context.mounted) return false;

        AppToast.show(context.localized.allowPhotoAccessInSettings);

        await Future.delayed(const Duration(milliseconds: 1500));

        await openAppSettings();

        return false;
      }
    } catch (e) {
      rethrow;
    }
  }

  static Widget shimmerLoadingBuilder(
    BuildContext context, {
    double? radius,
    Color? color,
    Color? backgroundColor,
    double? width,
  }) {
    return ShimmerBox(
      width: width ?? double.infinity,
      height: double.infinity,
      radius: radius ?? 24,
      color: color,
      backgroundColor: backgroundColor,
    );
  }
}
