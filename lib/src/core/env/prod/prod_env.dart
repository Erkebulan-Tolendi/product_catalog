import 'package:envied/envied.dart';

part 'prod_env.g.dart';

@Envied(path: 'env/.env.prod')
abstract final class ProdEnv {
  //
  /// <-- `API` -->
  //
  @EnviedField(varName: 'API_URL', useConstantCase: true)
  static const String apiUrl = _ProdEnv.apiUrl;
}
