import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/scopes/dependencies_scope.dart';
import 'package:product_catalog/src/core/presentation/scopes/repository_scope.dart';
import 'package:product_catalog/src/core/utils/layout/layout.dart';
import 'package:product_catalog/src/feature/initialization/containers/repository_storage.dart';
import 'package:product_catalog/src/feature/initialization/logic/composition_root.dart';
import 'package:product_catalog/src/feature/initialization/widget/material_context.dart';
import 'package:product_catalog/src/feature/settings/widget/settings_scope.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// {@template app}
/// [App] is an entry point to the application.
///
/// If a scope doesn't depend on any inherited widget returned by
/// [MaterialApp] or [WidgetsApp], like [Directionality] or [Theme],
/// and it should be available in the whole application, it can be
/// placed here.
/// {@endtemplate}
class App extends StatelessWidget {
  /// {@macro app}
  const App({required this.result, super.key});

  /// The result from the [CompositionRoot].
  final CompositionResult result;

  @override
  Widget build(BuildContext context) => DefaultAssetBundle(
    bundle: SentryAssetBundle(),
    child: DependenciesScope(
      dependencies: result.dependencies,
      child: RepositoryScope(
        create: (context) => RepositoryStorage(
          sharedPreferences: result.dependencies.sharedPreferences,
          packageInfo: result.dependencies.packageInfo,
          appSettingsDatasource: result.dependencies.appSettingsDatasource,
        ),
        child: const SettingsScope(child: WindowSizeScope(child: MaterialContext())),
      ),
    ),
  );
}
