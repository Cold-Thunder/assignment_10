import 'package:assignment/app/routers/route_names.dart';
import 'package:assignment/features/notices/presentation/notices_screen.dart';
import 'package:go_router/go_router.dart';


final routes = [
  
  GoRoute(
    path: RouteNames.noticecreen,
    builder: (context, state) => NoticesScreen() 
  ),
  
];