import 'package:auto_route/auto_route.dart';
import 'package:kasbit/app/router/app_router.gr.dart';
import 'package:kasbit/app/router/route_names.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: HomeRoute.page,
      path: RouteNames.home,
      initial: true,
    ),
  ];
}
