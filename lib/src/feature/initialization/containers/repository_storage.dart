import 'package:hive/hive.dart';
import 'package:product_catalog/src/core/env/env.dart';
import 'package:product_catalog/src/core/rest_client/rest_client.dart';
import 'package:product_catalog/src/feature/basket/data/basket_repository.dart';
import 'package:product_catalog/src/feature/basket/model/basket_item.dart';
import 'package:product_catalog/src/feature/home/data/home_remote_ds.dart';
import 'package:product_catalog/src/feature/home/data/home_repository.dart';
import 'package:product_catalog/src/feature/settings/data/app_settings_datasource.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class IRepositoryStorage {
  // dao's

  /// Network
  IRestClient get restClient;

  // Repositories

  IHomeRepository get homeRepository;

  IBasketRepository get basketRepository;

  // Data sources

  IHomeRemoteDS get homeRemoteDS;

  void close();
}

class RepositoryStorage implements IRepositoryStorage {
  RepositoryStorage({
    required SharedPreferencesWithCache sharedPreferences,
    required PackageInfo packageInfo,
    required AppSettingsDatasource appSettingsDatasource,
  }) : _packageInfo = packageInfo,
       _appSettingsDatasource = appSettingsDatasource;
  // ignore: unused_field
  final PackageInfo _packageInfo;
  // ignore: unused_field
  final AppSettingsDatasource _appSettingsDatasource;
  IRestClient? _restClient;
  final basketBox = Hive.box<BasketItem>('basket');
  @override
  Future<void> close() async {
    _restClient = null;
  }

  ///
  /// Network
  ///
  @override
  IRestClient get restClient => _restClient ??= RestClientDio(
    baseUrl: Env.apiUrl,
    dioClient: DioClient(
      baseUrl: Env.apiUrl,
      interceptor: const DioInterceptor(),
      packageInfo: _packageInfo,
      appSettingsDS: _appSettingsDatasource,
      // settings: SettingsDao(sharedPreferences: sharedPreferences),
    ),
  );

  ///
  /// Repositories
  ///
  @override
  IHomeRepository get homeRepository => HomeRepositoryImpl(remoteDS: homeRemoteDS);

  ///
  /// Remote datasources
  ///
  @override
  IHomeRemoteDS get homeRemoteDS => HomeRemoteDSImpl(restClient: restClient);

  @override
  IBasketRepository get basketRepository => BasketRepositoryImpl(box: basketBox);

  ///
  /// Data Access Object
  ///
}
