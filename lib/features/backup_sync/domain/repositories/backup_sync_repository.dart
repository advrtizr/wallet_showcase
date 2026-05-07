abstract class BackupSyncRepository {
  Future<String?> importBackup();
  Future<String?> exportBackup(String? storedHash);
}
