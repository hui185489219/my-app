import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 首页计数器状态。
class HomeController extends StateNotifier<int> {
  HomeController() : super(0);

  void increment() => state++;\n  void reset() => state = 0;
}

final homeControllerProvider =
    StateNotifierProvider<HomeController, int>(HomeController.new);
