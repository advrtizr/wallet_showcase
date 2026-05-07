import 'package:justpay/features/wallet_setup/presentation/bloc/wallet_bloc.dart';
import 'package:justpay/app/di/service_locator.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/core/utils/route_in_stack_util.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/app/router/app_router.dart';

abstract class WalletBlocListenerFunctionsProvider {
  static void listen(WalletState state) async {
    await Future.delayed(splashPageDuration);
    if (state is WalletCreated) {
      WalletEntity walletData = state.wallet;
      if (!RouteInStackUtil.routeInStack(CreationSuccessRoute.name)) {
        locator<AppRouter>()
            .push(CreationSuccessRoute(walletId: walletData.id));
        return;
      }
    }
    if (state is WalletRecovered) {
      WalletEntity walletData = state.wallet;
      if (!RouteInStackUtil.routeInStack(AccountSyncRoute.name)) {
        locator<AppRouter>().push(AccountSyncRoute(walletId: walletData.id));
        return;
      }
    }
    if (state is WalletLoaded) {
      WalletEntity walletData = state.wallet;
      if (!RouteInStackUtil.routeInStack(HomeRoute.name)) {
        locator<AppRouter>().pushAndPopUntil(HomeRoute(walletId: walletData.id),
            predicate: (route) => route.settings.name == SplashRoute.name);
        return;
      }
    }
    if (state is WalletNotFound) {
      if (!RouteInStackUtil.routeInStack(GreetingsRoute.name)) {
        locator<AppRouter>().pushAndPopUntil(GreetingsRoute(),
            predicate: (route) => route.settings.name == SplashRoute.name);
      }
    }
  }
}
