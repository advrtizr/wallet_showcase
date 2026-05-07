import 'package:auto_route/auto_route.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/app/router/app_router.dart';

abstract class RouteInStackUtil {
  static bool routeInStack(String name) {
    List<AutoRoutePage> routes = locator<AppRouter>().stack;
    bool isMatched = false;
    for (final route in routes) {
      if (isMatched) {
        break;
      }
      isMatched = route.name == name;
    }
    return isMatched;
  }
}
