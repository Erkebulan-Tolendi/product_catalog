import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/constant/constants.dart';
import 'package:product_catalog/src/core/constant/localization/localization.dart';
import 'package:product_catalog/src/core/utils/persisted_entry.dart';
import 'package:product_catalog/src/feature/initialization/model/app_theme.dart';
import 'package:product_catalog/src/feature/settings/data/theme_mode_codec.dart';
import 'package:product_catalog/src/feature/settings/model/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [AppSettingsDatasource] sets and gets app settings.
abstract interface class AppSettingsDatasource {
  /// Set app settings
  Future<void> setAppSettings(AppSettings appSettings);

  /// Load [AppSettings] from the source of truth.
  Future<AppSettings> getAppSettings();
}

final class AppSettingsDatasourceImpl implements AppSettingsDatasource {
  AppSettingsDatasourceImpl({required this.sharedPreferences});

  /// The instance of [SharedPreferences] used to read and write values.
  final SharedPreferencesAsync sharedPreferences;

  late final _appSettings = AppSettingsPersistedEntry(
    sharedPreferences: sharedPreferences,
    key: 'settings',
  );

  @override
  Future<AppSettings> getAppSettings() => _appSettings.read();

  @override
  Future<void> setAppSettings(AppSettings appSettings) => _appSettings.set(appSettings);
}

/// Persisted entry for [AppSettings]
class AppSettingsPersistedEntry extends SharedPreferencesEntry<AppSettings> {
  /// Create [AppSettingsPersistedEntry]
  AppSettingsPersistedEntry({required super.sharedPreferences, required super.key});

  late final _themeMode = StringPreferencesEntry(
    sharedPreferences: sharedPreferences,
    key: '$key.themeMode',
  );

  late final _localeLanguageCode = StringPreferencesEntry(
    sharedPreferences: sharedPreferences,
    key: '$key.locale.languageCode',
  );

  late final _localeCountryCode = StringPreferencesEntry(
    sharedPreferences: sharedPreferences,
    key: '$key.locale.countryCode',
  );

  late final _textScale = DoublePreferencesEntry(
    sharedPreferences: sharedPreferences,
    key: '$key.textScale',
  );

  @override
  Future<AppSettings> read() async {
    final textScale = await _textScale.read();
    final themeMode = await _themeMode.read();
    // final themeSeedColor = await _themeSeedColor.read();
    final languageCode = await _localeLanguageCode.read();
    final countryCode = await _localeCountryCode.read();

    AppTheme? appTheme;

    if (themeMode != null) {
      // && themeSeedColor != null
      appTheme = AppTheme(
        themeMode: const ThemeModeCodec().decode(themeMode),
        // seed: Color(themeSeedColor),
      );
    }

    Locale? appLocale;

    if (languageCode != null) {
      appLocale = Locale(languageCode, countryCode);
    }

    if (appLocale == null) {
      await _localeLanguageCode.set($defaultLangCode);
      appLocale = const Locale($defaultLangCode);
    }

    // CityDTO? cityDTO;
    // if (cityStr != null) {
    //   try {
    //     cityDTO = CityDTO.fromJson(jsonDecode(cityStr) as Map<String, dynamic>);
    //   } catch (e, st) {
    //     cityDTO = null;
    //     TalkerLoggerUtil.talker.error('catch error', e, st);
    //   }
    // }

    return AppSettings(
      appTheme: appTheme ?? AppTheme(themeMode: ThemeMode.light),
      locale: appLocale,
      textScale: textScale,
    );
  }

  @override
  Future<void> remove() async {
    await (
      _themeMode.remove(),
      // _themeSeedColor.remove(),
      _localeLanguageCode.remove(),
      _localeCountryCode.remove(),
      _textScale.remove(),
    ).wait;
  }

  @override
  Future<void> set(AppSettings value) async {
    if (value.appTheme != null) {
      await _themeMode.set(const ThemeModeCodec().encode(value.appTheme!.themeMode));
      //(_themeSeedColor.set(value.appTheme!.seed.value),).wait;
    }

    await (
      _localeLanguageCode.set(value.locale.languageCode),
      _localeCountryCode.set(value.locale.countryCode ?? ''),
    ).wait;
    Localization.load(value.locale);

    if (value.textScale != null) {
      await _textScale.set(value.textScale!);
    }
  }
}
