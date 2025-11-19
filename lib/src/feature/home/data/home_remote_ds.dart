import 'package:product_catalog/src/core/rest_client/rest_client.dart';
import 'package:product_catalog/src/core/utils/talker_logger_util.dart';
import 'package:product_catalog/src/feature/home/model/product_dto.dart';

abstract interface class IHomeRemoteDS {
  Future<List<ProductDTO>> getProducts();

  Future<List<String>> getCategories();
}

class HomeRemoteDSImpl implements IHomeRemoteDS {
  const HomeRemoteDSImpl({required this.restClient});

  final IRestClient restClient;

  @override
  Future<List<ProductDTO>> getProducts() async {
    try {
      final response = await restClient.get('products');
      final list = (response['data']! as List).cast<Map<String, dynamic>>();
      return list.map((e) => ProductDTO.fromJson(e)).toList();
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#getProducts -', e, st);
      rethrow;
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      final response = await restClient.get('products/categories');
      final list = (response['data'] as List).cast<String>();
      return list;
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#getCategories -', e, st);
      rethrow;
    }
  }
}
