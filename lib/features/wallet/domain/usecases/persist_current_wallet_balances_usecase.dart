import 'package:justpay/features/wallet/domain/usecases/get_current_wallet_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_wallet_state_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/refresh_wallet_balance_usecase.dart';

class PersistCurrentWalletBalancesUseCase {
  final RefreshWalletBalanceUseCase _refreshWalletBalanceUseCase;
  final GetCurrentWalletUseCase _getCurrentWalletUseCase;
  final PersistWalletStateUseCase _persistWalletStateUseCase;

  const PersistCurrentWalletBalancesUseCase(
    this._refreshWalletBalanceUseCase,
    this._getCurrentWalletUseCase,
    this._persistWalletStateUseCase,
  );

  Future<void> call() async {
    _refreshWalletBalanceUseCase();
    await _persistWalletStateUseCase(_getCurrentWalletUseCase());
  }
}
