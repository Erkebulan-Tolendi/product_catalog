import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:product_catalog/src/core/constant/config.dart';
import 'package:product_catalog/src/core/utils/app_bloc_observer.dart';
import 'package:product_catalog/src/core/utils/bloc_transformer.dart';
import 'package:product_catalog/src/core/utils/logger.dart';
import 'package:product_catalog/src/feature/basket/model/basket_item.dart';
import 'package:product_catalog/src/feature/initialization/logic/composition_root.dart';
import 'package:product_catalog/src/feature/initialization/widget/app.dart';
import 'package:product_catalog/src/feature/initialization/widget/initialization_failed_app.dart';

/// {@template app_runner}
/// A class which is responsible for initialization and running the app.
/// {@endtemplate}
final class AppRunner {
  /// {@macro app_runner}
  const AppRunner(this.logger);

  /// The logger instance
  final Logger logger;

  /// Start the initialization and in case of success run application
  Future<void> initializeAndRun() async {
    final binding = WidgetsFlutterBinding.ensureInitialized();

    /// Preserve splash screen
    binding.deferFirstFrame();

    // Override logging
    FlutterError.onError = logger.logFlutterError;
    WidgetsBinding.instance.platformDispatcher.onError = logger.logPlatformDispatcherError;

    /// Setup bloc observer and transformer
    Bloc.observer = AppBlocObserver(logger);
    Bloc.transformer = SequentialBlocTransformer().transform;
    const config = Config();

    Future<void> initializeAndRun() async {
      try {
        final result = await CompositionRoot(config, logger).compose();

        /// Initialization Firebase
        // await Firebase.initializeApp(
        //   options: firebase_prod_options.DefaultFirebaseOptions.currentPlatform,
        // );

        // /// Initialization FCM
        // await NotificationService.instance.initialize();

        /// Attach this widget to the root of the tree.
        runApp(App(result: result));
      } catch (e, stackTrace) {
        logger.error('Initialization failed', error: e, stackTrace: stackTrace);
        runApp(InitializationFailedApp(error: e, stackTrace: stackTrace, onRetryInitialization: initializeAndRun));
      } finally {
        // Allow rendering
        binding.allowFirstFrame();
      }
    }

    WidgetsFlutterBinding.ensureInitialized();

    // Initialize Hive
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(BasketItemAdapter());

    // Open boxes
    await Hive.openBox<BasketItem>('basket');
    // Run the app
    await initializeAndRun();
  }
}
