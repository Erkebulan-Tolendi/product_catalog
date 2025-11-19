import 'package:auto_route/auto_route.dart';
import 'package:draggable_panel/draggable_panel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/constant/localization/localization.dart';
import 'package:product_catalog/src/feature/app/presentation/widgets/app_router_builder.dart';
import 'package:product_catalog/src/feature/app/router/app_router.dart';
import 'package:product_catalog/src/feature/initialization/logic/not_auth_logic.dart';
import 'package:product_catalog/src/feature/initialization/model/app_theme.dart';
import 'package:product_catalog/src/feature/settings/widget/settings_scope.dart';

/// {@template material_context}
/// [MaterialContext] is an entry point to the material context.
///
/// This widget sets locales, themes and routing.
/// {@endtemplate}
class MaterialContext extends StatelessWidget {
  /// {@macro material_context}
  const MaterialContext({super.key});

  // This global key is needed for [MaterialApp]
  // to work properly when Widgets Inspector is enabled.
  static final _globalKey = GlobalKey();

  // Global navigator key that will be used to access navigator from anywhere
  static final navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.settingsOf(context);
    final mediaQueryData = MediaQuery.of(context);

    return AppRouterBuilder(
      createRouter: (context) => AppRouter(),
      builder: (context, informationParser, routerDelegate, router) => MaterialApp.router(
        title: 'product_catalog',
        onGenerateTitle: (context) => 'product_catalog',
        routerDelegate: routerDelegate,
        routeInformationParser: informationParser,
        theme: settings.appTheme?.lightTheme ?? AppTheme.defaultTheme.lightTheme,
        darkTheme: settings.appTheme?.darkTheme ?? AppTheme.defaultTheme.darkTheme,
        themeMode: settings.appTheme?.themeMode ?? ThemeMode.system,
        themeAnimationCurve: Curves.fastOutSlowIn,
        themeAnimationDuration: const Duration(milliseconds: 500),
        // themeAnimationStyle: AnimationStyle.noAnimation,
        locale: settings.locale,
        localizationsDelegates: Localization.localizationDelegates,
        supportedLocales: Localization.supportedLocales,
        builder: (context, child) {
          if (kDebugMode) child = _ChildWidget(router: router, child: child!);
          child = MediaQuery(
            key: _globalKey,
            data: mediaQueryData.copyWith(
              textScaler: TextScaler.linear(mediaQueryData.textScaler.scale(settings.textScale ?? 1).clamp(0.5, 2)),
            ),
            child: child!,
          );
          if (!kDebugMode) {
            return child;
          } else {
            return Banner(message: 'Prod', location: BannerLocation.bottomEnd, child: child);
          }
        },
      ),
    );
  }
}

class _ChildWidget extends StatefulWidget {
  const _ChildWidget({required this.child, required this.router});
  final Widget child;
  final StackRouter router;

  @override
  State<_ChildWidget> createState() => _ChildWidgetState();
}

class _ChildWidgetState extends State<_ChildWidget> {
  final DraggablePanelController controller = DraggablePanelController();

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggablePanel(
      controller: controller,
      items: [
        DraggablePanelItem(
          enableBadge: false,
          icon: Icons.developer_board,
          onTap: (localContext) {
           
          },
        ),
        DraggablePanelItem(
          enableBadge: false,
          icon: Icons.http,
          onTap: (localContext) {
            widget.router.push(const TalkerLoggerRoute());
          },
        ),
        DraggablePanelItem(
          enableBadge: false,
          icon: Icons.add_reaction_rounded,
          onTap: (localContext) {
            // widget.router.push(const IconsDevRoute());
          },
        ),
      ],
      buttons: [
        DraggablePanelButtonItem(
          icon: Icons.copy,
          onTap: (context) {
            // Hide
            controller.toggle(context);
          },
          label: 'Cookie',
        ),
        DraggablePanelButtonItem(
          icon: Icons.token,
          onTap: (context) {
            NotAuthLogic().statusSubject.add(NotAuthLogicStatus.unauthorized);

            // Hide
            controller.toggle(context);
          },
          label: 'Unauthorize',
        ),
      ],
      child: widget.child,
    );
  }
}
