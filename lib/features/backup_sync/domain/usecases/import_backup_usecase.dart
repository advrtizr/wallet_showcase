import 'package:justpay/features/backup_sync/domain/repositories/backup_sync_repository.dart';
import 'package:justpay/features/wallet/domain/usecases/refresh_wallet_balance_usecase.dart';

class ImportBackupUseCase {
  final BackupSyncRepository _backupSyncRepository;
  final RefreshWalletBalanceUseCase _refreshWalletBalanceUseCase;

  const ImportBackupUseCase(
    this._backupSyncRepository,
    this._refreshWalletBalanceUseCase,
  );

  Future<bool> call() async {
    final bool isImported = await _backupSyncRepository.importBackup() != null;
    if (isImported) {
      _refreshWalletBalanceUseCase();
    }
    return isImported;
  }
}
