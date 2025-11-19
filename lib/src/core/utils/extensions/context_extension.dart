import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/constant/localization/localization.dart';
import 'package:product_catalog/src/core/constant/localization/translations/app_localizations.g.dart';
import 'package:product_catalog/src/core/presentation/scopes/dependencies_scope.dart';
import 'package:product_catalog/src/core/presentation/scopes/repository_scope.dart';
import 'package:product_catalog/src/core/theme/extensions/app_button_theme.dart';
import 'package:product_catalog/src/core/theme/extensions/app_text_theme.dart';
import 'package:product_catalog/src/core/utils/screen_util.dart';
import 'package:product_catalog/src/feature/initialization/containers/repository_storage.dart';
import 'package:product_catalog/src/feature/initialization/model/dependencies_container.dart';
import 'package:product_catalog/src/feature/settings/widget/settings_scope.dart';

/// List of extensions for [BuildContext]
extension ContextExtension on BuildContext {
  /// Obtain the nearest widget of the given type T,
  /// which must be the type of a concrete [InheritedWidget] subclass,
  /// and register this build context with that widget such that
  /// when that widget changes (or a new widget of that type is introduced,
  /// or the widget goes away), this build context is rebuilt so that it can
  /// obtain new values from that widget.
  T? inhMaybeOf<T extends InheritedWidget>({bool listen = true}) =>
      listen ? dependOnInheritedWidgetOfExactType<T>() : getInheritedWidgetOfExactType<T>();

  /// Obtain the nearest widget of the given type T,
  /// which must be the type of a concrete [InheritedWidget] subclass,
  /// and register this build context with that widget such that
  /// when that widget changes (or a new widget of that type is introduced,
  /// or the widget goes away), this build context is rebuilt so that it can
  /// obtain new values from that widget.
  T inhOf<T extends InheritedWidget>({bool listen = true}) =>
      inhMaybeOf<T>(listen: listen) ??
      (throw ArgumentError(
        'Out of scope, not found inherited widget '
            'a $T of the exact type',
        'out_of_scope',
      ));

  /// Maybe inherit specific aspect from [InheritedModel].
  T? maybeInheritFrom<A extends Object, T extends InheritedModel<A>>({A? aspect}) =>
      InheritedModel.inheritFrom<T>(this, aspect: aspect);

  /// Inherit specific aspect from [InheritedModel].
  T inheritFrom<A extends Object, T extends InheritedModel<A>>({A? aspect}) =>
      maybeInheritFrom(aspect: aspect) ??
      (throw ArgumentError(
        'Out of scope, not found inherited model '
            'a $T of the exact type',
        'out_of_scope',
      ));

  /// Allows access to dependencies
  DependenciesContainer get dependencies => DependenciesScope.of(this);

  /// Allow access to repositories
  IRepositoryStorage get repository => RepositoryScope.of(this);

  /// Retrieves the [AppLocalizations] instance associated with the current [BuildContext].
  ///
  /// Allows access to localized strings and resources throughout the app.
  AppLocalizations get localized => Localization.of(this);

  /// Selected language
  Locale get currentLocale => SettingsScope.settingsOf(this).locale;

  /// Retrieves the [ThemeData] associated with the current [BuildContext].
  ///
  /// Provides access to the current theme's properties, such as colors, typography, and shapes.
  ThemeData get theme => Theme.of(this);

  /// Retrieves the [TextTheme] from the current [ThemeData].
  ///
  /// Provides access to the text styles defined in the current theme.
  TextTheme get textTheme => theme.textTheme;

  /// The current button theme
  AppButtonTheme get buttonTheme => theme.extension<AppButtonTheme>()!;

  AppTextTheme get appTextTheme => theme.extension<AppTextTheme>()!;

  ScreenSize get deviceSize => ScreenUtil.screenSizeOf(this);
}

extension OrientationX on Orientation {
  T whenByValue<T extends Object?>({required T portrait, required T landscape}) {
    switch (this) {
      case Orientation.portrait:
        return portrait;
      case Orientation.landscape:
        return landscape;
    }
  }

  T maybeWhenByValue<T extends Object?>({required T orElse, T? portrait, T? landscape}) =>
      whenByValue<T>(portrait: portrait ?? orElse, landscape: landscape ?? orElse);
}
