import 'package:flutter/material.dart';
import 'package:product_catalog/src/feature/app/router/router_observer.dart';

/// A factory class that creates a list of [NavigatorObserver] instances.
///
/// This class provides a convenient way to supply custom navigator observers
/// to the `MaterialApp` or `Navigator` widgets in your Flutter application.
/// It includes observers such as [HeroController] for hero animations
/// and [RouterObserver] for logging navigation events.
class NavigatorObserversFactory {
  /// Creates a constant [NavigatorObserversFactory] instance.
  const NavigatorObserversFactory();

  /// Returns a list of [NavigatorObserver] instances.
  ///
  /// The list includes:
  /// - [HeroController]: Manages hero animations between routes.
  /// - [RouterObserver]: Custom observer for logging or tracking route changes.
  ///
  /// You can uncomment and add other observers like `SentryNavigatorObserver`
  /// for error tracking and performance monitoring.
  List<NavigatorObserver> call() => [
    // SentryNavigatorObserver(),
    HeroController(),
    RouterObserver(),
  ];
}
