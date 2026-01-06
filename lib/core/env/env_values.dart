import 'env_config.dart';

class EnvValues {
  static const dev = EnvConfig(
    baseUrl: '',
    enableLogging: true,
    appName: 'MyApp (Dev)',
  );

  static const staging = EnvConfig(
    baseUrl: '',
    enableLogging: true,
    appName: 'MyApp (Staging)',
  );

  static const prod = EnvConfig(
    baseUrl: '',
    enableLogging: false,
    appName: 'MyApp',
  );
}
