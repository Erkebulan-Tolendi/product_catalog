import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/feature/app/presentation/app_presentation_page.dart';
import 'package:product_catalog/src/feature/basket/presentation/pages/basket_page.dart';
import 'package:product_catalog/src/feature/home/presentation/home_presentation.dart';
import 'package:product_catalog/src/feature/home/presentation/pages/detail_image_page.dart';
import 'package:product_catalog/src/feature/home/presentation/pages/search_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material(); //.cupertino, .adaptive ..etc

  @override
  List<AutoRoute> get routes => [
    /// Dev pages
    AutoRoute(page: TempRoute.page),
    AutoRoute(page: TempRoute.page),
    AutoRoute(page: TempRoute.page),
    AutoRoute(page: TalkerLoggerRoute.page),

    /// Index, home, app
    AutoRoute(
      initial: true,
      page: LauncherRoute.page,
      children: [
        AutoRoute(
          page: BaseHomeTab.page,
          children: [AutoRoute(page: HomeRoute.page, initial: true)],
          guards: [NavigationGuard()],
        ),
        AutoRoute(
          page: BaseBasketTab.page,
          children: [AutoRoute(page: BasketRoute.page, initial: true)],
          guards: [NavigationGuard()],
        ),
        AutoRoute(page: TempRoute.page),
      ],
    ),

    /// Main Pages
    AutoRoute(page: ProductDetailRoute.page),
    AutoRoute(page: DetailImageRoute.page),
    AutoRoute(page: SearchRoute.page),

  ];
}

@RoutePage(name: 'BaseHomeTab')
class BaseHomePage extends AutoRouter {
  const BaseHomePage({super.key});
}

@RoutePage(name: 'BaseBasketTab')
class BaseBasketPage extends AutoRouter {
  const BaseBasketPage({super.key});
}

class NavigationGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {}
}
