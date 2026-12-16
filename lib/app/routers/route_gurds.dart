

import 'package:assignment/app/routers/route_names.dart';

String? authGuard(bool loggedIn, String location) {
  if (!loggedIn && location != RouteNames.noticecreen) {
    return RouteNames.noticecreen;
  }

  return null;
}