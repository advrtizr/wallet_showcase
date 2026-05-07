import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';

abstract class WalletStateRepository {
  Stream<WalletEntity?>? get walletState;
  WalletEntity? get currentWallet;

  bool hasWallet();

  Future<OperationResult> load(String walletId);

  Future<bool> sync(String walletId);

  void refreshBalance();

  Future<void> persist(WalletEntity? wallet);
}
