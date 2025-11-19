import 'dart:async';

import 'package:product_catalog/src/core/utils/logger.dart';
import 'package:product_catalog/src/feature/initialization/logic/app_runner.dart';

void main() {
  final logger = DeveloperLogger(
    // const LoggingOptions(level: LogLevel.fatal),
  );

  runZonedGuarded(() => AppRunner(logger).initializeAndRun(), logger.logZoneError);
}
