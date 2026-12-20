/// 全局常量配置。
class AppConstants {
  AppConstants._();

  /// 应用名称。
  static const String appName = 'my-app';

  /// 接口基础地址，按环境替换。
  static const String baseUrl = 'https://api.example.com';

  /// 接口超时时间（秒）。
  static const int connectTimeout = 15;
  static const int receiveTimeout = 15;
}
