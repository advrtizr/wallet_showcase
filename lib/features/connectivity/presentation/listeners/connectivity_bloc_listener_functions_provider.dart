import 'package:justpay/features/connectivity/presentation/bloc/connectivity_bloc.dart';
import 'package:justpay/core/utils/route_in_stack_util.dart';
import 'package:justpay/app/router/app_router.dart';

import '../../../../app/di/service_locator.dart';

abstract class ConnectivityBlocListenerFunctionsProvider {
  static void listen(ConnectivityState state) {
    bool isCreationFlow =
        RouteInStackUtil.routeInStack(WalletCreateRoute.name) || RouteInStackUtil.routeInStack(WalletRecoverRoute.name);

    if (state is ConnectivityOk &&
        !state.isWalletExist &&
        isCreationFlow &&
        !RouteInStackUtil.routeInStack(FlightModeRoute.name)) {
      locator<AppRouter>().push(FlightModeRoute());
      return;
    }

    if (state is ConnectivityLost &&
        state.isWalletExist &&
        !RouteInStackUtil.routeInStack(OfflineModeRoute.name) &&
        !RouteInStackUtil.routeInStack(CreationSuccessRoute.name)) {
      locator<AppRouter>().push(OfflineModeRoute());
      return;
    }
  }
}
