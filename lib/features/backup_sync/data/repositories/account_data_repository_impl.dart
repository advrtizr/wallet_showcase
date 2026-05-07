import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:justpay/features/backup_sync/domain/repositories/account_data_repository.dart';
import 'package:path_provider/path_provider.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class AccountDataRepositoryImpl implements AccountDataRepository {
  AccountDataRepositoryImpl(this._walletApi);

  final IWalletClient _walletApi;
  final String _accountFileExt = 'hibon';

  Uint8List _exportAsBytes() {
    return _walletApi.getAccount();
  }

  bool _importAsBytes(Uint8List accountBytes) {
    return _walletApi.setBackup(accountBytes);
  }

  @override
  Future<File> exportAccountData() async {
    final String publicKey = base64Url.encode(_walletApi.getPublicKey());
    final Directory tempDir = await getTemporaryDirectory();
    final String accountFileTempPath =
        '${tempDir.path}/$publicKey.$_accountFileExt';
    return File(accountFileTempPath).writeAsBytes(_exportAsBytes());
  }

  @override
  Future<bool> importAccountData(String accountFilePath) async {
    final String publicKey = base64Url.encode(_walletApi.getPublicKey());
    if (accountFilePath.contains(_accountFileExt) &&
        accountFilePath.contains(publicKey)) {
      final File accountFile = File(accountFilePath);
      final Uint8List accountBytes = await accountFile.readAsBytes();
      return _importAsBytes(accountBytes);
    }
    return false;
  }
}
