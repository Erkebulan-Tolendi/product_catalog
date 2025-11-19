import 'package:animations/animations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:product_catalog/src/feature/app/router/app_router.dart';
import 'package:product_catalog/src/feature/basket/bloc/basket_bloc.dart';

class Base extends StatefulWidget {
  const Base({super.key});

  @override
  State<Base> createState() => _BaseState();
}

class _BaseState extends State<Base> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      overlayColor: const Color.fromRGBO(0, 0, 0, 0.6),
      child: AutoTabsScaffold(
        backgroundColor: AppColors.background,
        routes: const [BaseHomeTab(), BaseBasketTab()],
        extendBody: true,
        transitionBuilder: (context, child, animation) {
          return PageTransitionSwitcher(
            duration: const Duration(seconds: 2),
            reverse: true,
            transitionBuilder: (Widget child, Animation<double> animation1, Animation<double> secondaryAnimation) {
              return FadeThroughTransition(
                fillColor: Colors.transparent,
                animation: animation,
                secondaryAnimation: secondaryAnimation,
                child: child,
              );
            },
            child: child,
          );
        },

        bottomNavigationBuilder: (context, tabsRouter) =>
            _BaseBottomNavbar(tabsRouter: tabsRouter, tabController: _tabController),
      ),
    );
  }
}

class _BaseBottomNavbar extends StatelessWidget {
  const _BaseBottomNavbar({required this.tabsRouter, required this.tabController});
  final TabsRouter tabsRouter;
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.08), blurRadius: 80)],
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewPaddingOf(context).bottom),
        child: Material(
          color: Colors.white,
          child: TabBar(
            padding: const EdgeInsets.only(top: 12.5, bottom: 3.5),
            tabAlignment: TabAlignment.fill,
            controller: tabController,
            enableFeedback: true,
            dividerHeight: 0,
            overlayColor: WidgetStateProperty.all(AppColors.grayLight1),
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: Colors.transparent,
            indicatorWeight: 0.01,
            labelColor: AppColors.black,
            unselectedLabelColor: AppColors.base500,
            labelStyle: context.appTextTheme.captionMedium11,
            unselectedLabelStyle: context.appTextTheme.captionMedium11,
            splashBorderRadius: BorderRadius.circular(12.0),
            onTap: (index) {
              HapticFeedback.lightImpact();
              if (tabsRouter.activeIndex == 2) {
                BlocProvider.of<BasketBloc>(context).add(BasketLoad());
              }
              if (tabsRouter.activeIndex == index) {
                tabsRouter.maybePopTop();
              } else {
                tabsRouter.setActiveIndex(index);
              }
            },
            tabs: [
              CustomTabWidget(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home_filled),
                title: 'Home',
                currentIndex: tabController.index,
                tabIndex: 0,
              ),
              CustomTabWidget(
                icon: Icon(Icons.shopping_cart_outlined),
                activeIcon: Icon(Icons.shopping_cart),
                title: 'Basket',
                currentIndex: tabController.index,
                tabIndex: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTabWidget extends StatelessWidget {
  final Widget icon;
  final Widget activeIcon;
  final String title;
  final int currentIndex;
  final int tabIndex;
  const CustomTabWidget({
    super.key,
    required this.icon,
    required this.activeIcon,
    required this.title,
    required this.currentIndex,
    required this.tabIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Tab(
      height: 50,
      text: title,
      iconMargin: const EdgeInsets.only(bottom: 4),
      icon: tabIndex == currentIndex ? activeIcon : icon,
    );
  }
}
