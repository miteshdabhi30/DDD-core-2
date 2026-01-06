import 'app_environment.dart';
import 'env_config.dart';
import 'env_values.dart';

class Env {
  static late EnvConfig config;

  static void init(AppEnvironment environment) {
    switch (environment) {
      case AppEnvironment.dev:
        config = EnvValues.dev;
        break;
      case AppEnvironment.staging:
        config = EnvValues.staging;
        break;
      case AppEnvironment.prod:
        config = EnvValues.prod;
        break;
    }
  }
}
