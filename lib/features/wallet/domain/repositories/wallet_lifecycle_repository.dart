import 'dart:typed_data';

import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';

abstract class WalletLifecycleRepository {
  Stream<WalletEntity?>? get walletState;

  WalletEntity? get walletData;

  Future<OperationResult> create(
    Uint8List pinCode,
    Uint8List mnemonic,
    bool isRecovered,
  );

  Future<OperationResult> load(String walletId);

  Future<bool> delete(String walletId);

  Future<bool> sync(String walletId);

  void refreshBalance();

  Future<void> persist(WalletEntity? wallet);
}
