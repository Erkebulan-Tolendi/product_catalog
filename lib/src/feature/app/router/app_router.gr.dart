// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [BaseBasketPage]
class BaseBasketTab extends PageRouteInfo<void> {
  const BaseBasketTab({List<PageRouteInfo>? children})
      : super(
          BaseBasketTab.name,
          initialChildren: children,
        );

  static const String name = 'BaseBasketTab';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BaseBasketPage();
    },
  );
}

/// generated route for
/// [BaseHomePage]
class BaseHomeTab extends PageRouteInfo<void> {
  const BaseHomeTab({List<PageRouteInfo>? children})
      : super(
          BaseHomeTab.name,
          initialChildren: children,
        );

  static const String name = 'BaseHomeTab';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BaseHomePage();
    },
  );
}

/// generated route for
/// [BasketPage]
class BasketRoute extends PageRouteInfo<void> {
  const BasketRoute({List<PageRouteInfo>? children})
      : super(
          BasketRoute.name,
          initialChildren: children,
        );

  static const String name = 'BasketRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BasketPage();
    },
  );
}


class CategoriesRouteArgs {
  const CategoriesRouteArgs({
    this.key,
    required this.categories,
  });

  final Key? key;

  final List<String> categories;

  @override
  String toString() {
    return 'CategoriesRouteArgs{key: $key, categories: $categories}';
  }
}

/// generated route for
/// [DetailImagePage]
class DetailImageRoute extends PageRouteInfo<DetailImageRouteArgs> {
  DetailImageRoute({
    Key? key,
    List<String>? images,
    int initialIndex = 0,
    List<PageRouteInfo>? children,
  }) : super(
          DetailImageRoute.name,
          args: DetailImageRouteArgs(
            key: key,
            images: images,
            initialIndex: initialIndex,
          ),
          initialChildren: children,
        );

  static const String name = 'DetailImageRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailImageRouteArgs>(
          orElse: () => const DetailImageRouteArgs());
      return DetailImagePage(
        key: args.key,
        images: args.images,
        initialIndex: args.initialIndex,
      );
    },
  );
}

class DetailImageRouteArgs {
  const DetailImageRouteArgs({
    this.key,
    this.images,
    this.initialIndex = 0,
  });

  final Key? key;

  final List<String>? images;

  final int initialIndex;

  @override
  String toString() {
    return 'DetailImageRouteArgs{key: $key, images: $images, initialIndex: $initialIndex}';
  }
}

/// generated route for
/// [HomePage]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const HomePage());
    },
  );
}

/// generated route for
/// [Launcher]
class LauncherRoute extends PageRouteInfo<void> {
  const LauncherRoute({List<PageRouteInfo>? children})
      : super(
          LauncherRoute.name,
          initialChildren: children,
        );

  static const String name = 'LauncherRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const Launcher();
    },
  );
}

/// generated route for
/// [ProductDetailPage]
class ProductDetailRoute extends PageRouteInfo<ProductDetailRouteArgs> {
  ProductDetailRoute({
    Key? key,
    required ProductDTO product,
    VoidCallback? onTapAdd,
    VoidCallback? onTapRemove,
    List<PageRouteInfo>? children,
  }) : super(
          ProductDetailRoute.name,
          args: ProductDetailRouteArgs(
            key: key,
            product: product,
            onTapAdd: onTapAdd,
            onTapRemove: onTapRemove,
          ),
          initialChildren: children,
        );

  static const String name = 'ProductDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductDetailRouteArgs>();
      return ProductDetailPage(
        key: args.key,
        product: args.product,
        onTapAdd: args.onTapAdd,
        onTapRemove: args.onTapRemove,
      );
    },
  );
}

class ProductDetailRouteArgs {
  const ProductDetailRouteArgs({
    this.key,
    required this.product,
    this.onTapAdd,
    this.onTapRemove,
  });

  final Key? key;

  final ProductDTO product;

  final VoidCallback? onTapAdd;

  final VoidCallback? onTapRemove;

  @override
  String toString() {
    return 'ProductDetailRouteArgs{key: $key, product: $product, onTapAdd: $onTapAdd, onTapRemove: $onTapRemove}';
  }
}

/// generated route for
/// [SearchPage]
class SearchRoute extends PageRouteInfo<void> {
  const SearchRoute({List<PageRouteInfo>? children})
      : super(
          SearchRoute.name,
          initialChildren: children,
        );

  static const String name = 'SearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SearchPage();
    },
  );
}

/// generated route for
/// [TalkerLoggerPage]
class TalkerLoggerRoute extends PageRouteInfo<void> {
  const TalkerLoggerRoute({List<PageRouteInfo>? children})
      : super(
          TalkerLoggerRoute.name,
          initialChildren: children,
        );

  static const String name = 'TalkerLoggerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TalkerLoggerPage();
    },
  );
}

/// generated route for
/// [TempPage]
class TempRoute extends PageRouteInfo<TempRouteArgs> {
  TempRoute({
    Key? key,
    required Widget child,
    bool hasScaffold = true,
    List<PageRouteInfo>? children,
  }) : super(
          TempRoute.name,
          args: TempRouteArgs(
            key: key,
            child: child,
            hasScaffold: hasScaffold,
          ),
          initialChildren: children,
        );

  static const String name = 'TempRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TempRouteArgs>();
      return TempPage(
        key: args.key,
        child: args.child,
        hasScaffold: args.hasScaffold,
      );
    },
  );
}

class TempRouteArgs {
  const TempRouteArgs({
    this.key,
    required this.child,
    this.hasScaffold = true,
  });

  final Key? key;

  final Widget child;

  final bool hasScaffold;

  @override
  String toString() {
    return 'TempRouteArgs{key: $key, child: $child, hasScaffold: $hasScaffold}';
  }
}
