import 'dart:developer';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:talker_flutter/talker_flutter.dart';

class TalkerLoggerUtil {
  TalkerLoggerUtil._internal();
  static final TalkerLoggerUtil _instance = TalkerLoggerUtil._internal();
  factory TalkerLoggerUtil() => _instance;

  static final Talker talker = TalkerFlutter.init(settings: TalkerSettings(useConsoleLogs: !kReleaseMode));

  static final theme = TalkerScreenTheme(
    backgroundColor: AppColors.grayLight2,
    textColor: AppColors.grayDeep2,
    cardColor: AppColors.white,
    logColors: {
      'error': const Color.fromARGB(255, 239, 83, 80),
      'critical': const Color.fromARGB(255, 198, 40, 40),
      'info': const Color.fromARGB(255, 66, 165, 245),
      'debug': const Color.fromARGB(255, 158, 158, 158),
      'verbose': const Color.fromARGB(255, 189, 189, 189),
      'warning': const Color.fromARGB(255, 239, 108, 0),

      // Http
      'httpError': const Color.fromARGB(255, 239, 83, 80),
      'httpRequest': const Color(0xFFF602C1),
      'httpResponse': AppColors.primaryGreen,

      // Bloc
      'blocEvent': const Color(0xFF63FAFE),
      'blocTransition': const Color(0xFF56FEA8),
      'blocClose': const Color(0xFFFF005F),
      'blocCreate': const Color.fromARGB(255, 120, 230, 129),

      // Flutter
      'route': const Color(0xFFAF5FFF),
    },
  );
}

extension TalkerFlutterExt on Talker {
  static Talker init({
    TalkerLogger? logger,
    TalkerObserver? observer,
    TalkerSettings? settings,
    TalkerFilter? filter,
  }) => Talker(
    logger: (logger ?? TalkerLogger()).copyWith(output: _defaultFlutterOutput),
    settings: settings,
    observer: observer,
    filter: filter,
  );

  static dynamic _defaultFlutterOutput(String message) {
    if (kIsWeb) {
      log(message);
      return;
    }
    if ([TargetPlatform.iOS, TargetPlatform.macOS].contains(defaultTargetPlatform)) {
      log(message, name: 'TCTN');
      return;
    }
    debugPrint(message);
  }
}
