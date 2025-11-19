

import 'package:dio/dio.dart';
import 'package:product_catalog/src/core/utils/talker_logger_util.dart';
import 'package:product_catalog/src/feature/settings/data/app_settings_datasource.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';
// ignore: depend_on_referenced_packages
import 'package:uuid/uuid.dart';

class DioClient {
  factory DioClient({
    required String baseUrl,
    required Interceptor interceptor,

    required PackageInfo packageInfo,
    // required ISettingsDao settings,
    required AppSettingsDatasource appSettingsDS,
    Dio? initialDio,
    bool useInterceptorWrapper = true,
  }) => DioClient._internal(
    baseUrl: baseUrl,
    initialDio: initialDio,
    interceptor: interceptor,

    packageInfo: packageInfo,
    // settings: settings,
    appSettingsDS: appSettingsDS,
    useInterceptorWrapper: useInterceptorWrapper,
  );

  DioClient._internal({
    required String baseUrl,
    required Interceptor interceptor,

    required PackageInfo packageInfo,
    // required ISettingsDao settings,
    required AppSettingsDatasource appSettingsDS,
    required Dio? initialDio,
    required bool useInterceptorWrapper,
  }) : dio = initialDio ?? Dio(BaseOptions(baseUrl: baseUrl)) {
    _initInterceptors(
      dioInterceptor: interceptor,

      packageInfo: packageInfo,
      // settings: settings,
      appSettingsDS: appSettingsDS,
      useInterceptorWrapper: useInterceptorWrapper,
      uuid: const Uuid(),
    );
  }

  final Dio dio;

  void _initInterceptors({
    required Interceptor dioInterceptor,

    required PackageInfo packageInfo,
    // required ISettingsDao settings,
    required AppSettingsDatasource appSettingsDS,
    required bool useInterceptorWrapper,
    required Uuid uuid,
  }) {
    if (useInterceptorWrapper) {
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) async {
            final appSettings = await appSettingsDS.getAppSettings();
            options.headers['Accept'] = 'application/json';
            options.headers['version'] = packageInfo.version;
            options.headers['Accept-Language'] = appSettings.locale.languageCode;
            options.headers['X-Request-Id'] = uuid.v1();

            return handler.next(options);
          },
          onError: (e, handler) => handler.next(e),
        ),
      );
    }

    /// Adds `TalkerDioLogger` to intercept Dio requests and responses and
    /// log them using Talker service.
    dio.interceptors.add(
      TalkerDioLogger(
        talker: TalkerLoggerUtil.talker,
        settings: const TalkerDioLoggerSettings(
          printRequestHeaders: true,
          printResponseHeaders: true,
          printResponseData: false,
        ),
      ),
    );

    dio.interceptors.add(dioInterceptor);
  }
}
