import 'package:product_catalog/src/feature/home/data/home_remote_ds.dart';

import 'package:product_catalog/src/feature/home/model/product_dto.dart';

abstract interface class IHomeRepository {
  Future<List<ProductDTO>> getProducts();
  Future<List<String>> getCategories();
}

class HomeRepositoryImpl implements IHomeRepository {
  const HomeRepositoryImpl({required IHomeRemoteDS remoteDS}) : _remoteDS = remoteDS;

  final IHomeRemoteDS _remoteDS;

  @override
  Future<List<ProductDTO>> getProducts() async {
    try {
      final products = await _remoteDS.getProducts();
      return products;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      final products = await _remoteDS.getCategories();
      return products;
    } catch (e) {
      rethrow;
    }
  }
}
