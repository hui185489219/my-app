import 'package:go_router/go_router.dart';

import '../../core/constants/app_routes.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/detail/presentation/detail_page.dart';

/// 应用路由表。
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: AppRoutes.detail,
      builder: (context, state) => const DetailPage(),
    ),
  ],
  errorBuilder: (context, state) => const _NotFoundPage(),
);

class _NotFoundPage extends StatelessWidget {
  const _NotFoundPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('页面不存在')),
      body: const Center(child: Text('404')),
    );
  }
}
