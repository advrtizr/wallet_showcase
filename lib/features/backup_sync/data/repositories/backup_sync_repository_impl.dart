import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:justpay/core/logging/logger.dart';
import 'package:justpay/core/models/operation_result.dart';
import 'package:justpay/core/network/http/rest_requests/export_backup.dart';
import 'package:justpay/core/network/http/rest_requests/import_backup.dart';
import 'package:justpay/core/network/network_wrapper.dart';
import 'package:justpay/features/backup_sync/domain/repositories/backup_sync_repository.dart';
import 'package:justpay/core/wallet/wallet_client.dart';
import 'package:tagion_wallet_api/exception/wallet_exception.dart';

class BackupSyncRepositoryImpl implements BackupSyncRepository {
  const BackupSyncRepositoryImpl(this._walletApi, this._networkWrapper);

  final IWalletClient _walletApi;
  final INetworkWrapper _networkWrapper;

  static const String _backupHashStub = 'backupHashStub';

  @override
  Future<String?> importBackup() async {
    if (_walletApi.checkWalletLogin()) {
      try {
        final String publicKeyHash = _calcHash(_walletApi.getPublicKey());

        final OperationResult importResult = await _networkWrapper.performRest(
          ImportBackup(
            publicKeyHash: publicKeyHash,
          ),
        );

        if (!importResult.isSuccess &&
            importResult.errorCode == ErrorCode.item_not_found) {
          return _backupHashStub;
        }

        if (importResult.isSuccess && importResult.data != null) {
          final bool isSet =
              _walletApi.setBackup(importResult.data as Uint8List);
          if (!isSet) {
            throw WalletException(0, 'Failed to set backup');
          }

          return _calcHash(_walletApi.getAccount());
        }
      } on WalletException catch (e) {
        Logger.error(
          message: 'An error occurred while importing a backup: ${e.message}',
        );
        return null;
      } on Exception catch (e) {
        Logger.error(
          message:
              'An error occurred while importing derivers: ${e.toString()}',
        );
        return null;
      }
    }
    return null;
  }

  @override
  Future<String?> exportBackup(String? storedHash) async {
    try {
      final String currentHash = _calcHash(_walletApi.getAccount());

      if (currentHash == storedHash) {
        return storedHash;
      }

      final String publicKeyHash = _calcHash(_walletApi.getPublicKey());
      final Uint8List backupData = _walletApi.getBackup();

      final OperationResult exportResult = await _networkWrapper.performRest(
        ExportBackup(
          publicKeyHash: publicKeyHash,
          backupData: backupData,
        ),
      );

      if (!exportResult.isSuccess) {
        return storedHash;
      }

      return currentHash;
    } on WalletException catch (e) {
      Logger.error(
        message: 'An error occurred while exporting derivers: ${e.message}',
      );
      return storedHash;
    } on Exception catch (e) {
      Logger.error(
        message: 'An error occurred while exporting derivers: ${e.toString()}',
      );
      return storedHash;
    }
  }

  String _calcHash(List<int> value) {
    return sha1.convert(value).toString();
  }
}
