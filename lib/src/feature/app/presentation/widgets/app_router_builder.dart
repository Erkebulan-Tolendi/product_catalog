import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/feature/app/router/navigator_observers_factory.dart';

/// A type definition for a function that creates a [RootStackRouter].
///
/// This function takes a [BuildContext] and returns a [RootStackRouter] instance.
/// It is used to initialize the router within the [AppRouterBuilder].
typedef CreateRouter = RootStackRouter Function(BuildContext context);

/// A type definition for a function that builds a router widget.
///
/// The function takes:
/// - [BuildContext]: The build context.
/// - [RouteInformationParser<UrlState>]: A parser that converts route information into a URL state.
/// - [RouterDelegate<UrlState>]: A delegate that manages the router state and handles navigation.
/// - [RootStackRouter]: The router instance itself.
///
/// Returns a [Widget] that represents the router in the widget tree.
typedef RouterWidgetBuilder =
    Widget Function(
      BuildContext context,
      RouteInformationParser<UrlState> informationParser,
      RouterDelegate<UrlState> routerDelegate,
      RootStackRouter router,
    );

/// A [StatefulWidget] that builds and manages an application router.
///
/// [AppRouterBuilder] is responsible for creating a [RootStackRouter] using the provided [createRouter]
/// function and building the router widget using the [builder] function.
/// It ensures proper disposal of the router when the widget is removed from the widget tree.
class AppRouterBuilder extends StatefulWidget {
  /// Creates an [AppRouterBuilder] with the given [createRouter] and [builder] functions.
  ///
  /// - [createRouter]: A function that creates and returns a [RootStackRouter] instance.
  /// - [builder]: A function that builds the router widget using the provided parameters.
  const AppRouterBuilder({required this.createRouter, required this.builder, super.key});
  final CreateRouter createRouter;
  final RouterWidgetBuilder builder;

  @override
  State<AppRouterBuilder> createState() => _AppRouterBuilderState();
}

class _AppRouterBuilderState extends State<AppRouterBuilder> {
  late final RootStackRouter _router = widget.createRouter(context);

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(
    context,
    _router.defaultRouteParser(),
    _router.delegate(navigatorObservers: const NavigatorObserversFactory().call),
    _router,
  );
}
