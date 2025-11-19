import 'package:envied/envied.dart';

part 'stage_env.g.dart';

@Envied(path: 'env/.env.stage')
abstract final class StageEnv {
  //
  /// <-- `API` -->
  //
  @EnviedField(varName: 'API_URL', useConstantCase: true)
  static const String apiUrl = _StageEnv.apiUrl;
}
