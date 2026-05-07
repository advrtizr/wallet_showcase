import 'dart:convert';
import 'dart:typed_data';

import 'package:justpay/core/platform/path_provider.dart';
import 'package:justpay/core/security/scramble_util.dart';
import 'package:justpay/core/storage/secure_storage_provider.dart';
import 'package:justpay/features/security/domain/services/pin_code_provider.dart';
import 'package:justpay/core/wallet/wallet_client.dart';
import 'package:tagion_wallet_api/exception/wallet_exception.dart';

class WalletLifecycleService {
  const WalletLifecycleService(
    this._walletApi,
    this._pathProvider,
    this._secureStorage,
  );

  final IWalletClient _walletApi;
  final IPathProvider _pathProvider;
  final ISecureStorage _secureStorage;

  Future<bool> create(Uint8List pinCode, Uint8List mnemonic) async {
    try {
      final path = await _pathProvider.getApplpicationDocumentsPath();
      if (!_walletApi.provideWalletPath(path)) {
        return false;
      }

      _walletApi.createWallet(
        pinCode,
        mnemonic,
        Uint8List.fromList(utf8.encode('')),
      );
      _walletApi.loginToWallet(pinCode);
      return true;
    } on WalletException {
      return false;
    } finally {
      ScrambleUtil.scramble(pinCode);
      ScrambleUtil.scramble(mnemonic);
    }
  }

  Future<bool> canLoadWallet() async {
    final path = await _pathProvider.getApplpicationDocumentsPath();
    return _walletApi.provideWalletPath(path) && _walletApi.checkWallet();
  }

  Future<bool> delete() async {
    if (!_walletApi.deleteWallet()) {
      return false;
    }

    await _secureStorage.delete(PinCodeProvider.pinKey);
    return true;
  }
}
