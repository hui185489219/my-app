import 'package:get_it/get_it.dart';

import '../network/dio_client.dart';

/// 全局依赖注入容器。
final GetIt sl = GetIt.instance;

/// 初始化单例与服务，在 main() 中调用。
void setupLocator() {
  sl.registerLazySingleton<DioClient>(DioClient.new);
  sl<DioClient>().init();
}
