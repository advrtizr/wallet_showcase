import 'package:justpay/features/backup_sync/domain/repositories/backup_sync_repository.dart';

class ExportBackupUseCase {
  const ExportBackupUseCase(this._backupSyncRepository);

  final BackupSyncRepository _backupSyncRepository;

  Future<String?> call(String? storedHash) {
    return _backupSyncRepository.exportBackup(storedHash);
  }
}
