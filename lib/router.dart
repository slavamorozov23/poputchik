import 'package:auto_route/auto_route.dart';
import 'package:poputchik/features/websocket_android/presentation/pages/websocket_test_page.dart';

part 'router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: WebsocketTestRoute.page,
      initial: true,
      path: '/websocket-test',
    ),
  ];
}
