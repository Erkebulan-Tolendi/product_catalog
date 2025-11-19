import 'package:envied/envied.dart';

part 'dev_env.g.dart';

@Envied(path: 'env/.env.dev')
abstract final class DevEnv {
  //
  /// <-- `API` -->
  //
  @EnviedField(varName: 'API_URL', useConstantCase: true)
  static const String apiUrl = _DevEnv.apiUrl;
}
