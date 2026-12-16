import 'package:assignment/app/routers/app_routes.dart';
import 'package:assignment/app/routers/route_names.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: RouteNames.noticecreen,
  routes: routes
);