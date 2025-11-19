import 'package:product_catalog/src/core/env/env.dart';
import 'package:product_catalog/src/feature/initialization/model/environment.dart';

export 'dev/dev_env.dart';
export 'prod/prod_env.dart';
export 'stage/stage_env.dart';

final class Env {
  Env._();
  static String get apiUrl =>
      switch (Environment.from(const String.fromEnvironment('ENVIRONMENT'))) {
        Environment.dev => DevEnv.apiUrl,
        Environment.prod => ProdEnv.apiUrl,
        Environment.stage => StageEnv.apiUrl,
      };

  static String get api => '/api';
}
