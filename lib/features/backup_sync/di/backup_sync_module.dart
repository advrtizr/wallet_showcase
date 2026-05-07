import 'package:get_it/get_it.dart';
import 'package:justpay/core/network/network_wrapper.dart';
import 'package:justpay/features/backup_sync/data/repositories/account_data_repository_impl.dart';
import 'package:justpay/features/backup_sync/data/repositories/backup_sync_repository_impl.dart';
import 'package:justpay/features/backup_sync/domain/repositories/account_data_repository.dart';
import 'package:justpay/features/backup_sync/domain/repositories/backup_sync_repository.dart';
import 'package:justpay/features/backup_sync/domain/usecases/export_backup_usecase.dart';
import 'package:justpay/features/backup_sync/domain/usecases/export_account_data_usecase.dart';
import 'package:justpay/features/backup_sync/domain/usecases/import_account_data_usecase.dart';
import 'package:justpay/features/backup_sync/domain/usecases/import_backup_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/refresh_wallet_balance_usecase.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class BackupSyncModule {
  const BackupSyncModule._();

  static void registerDependencies(GetIt locator) {
    locator.registerFactory<AccountDataRepository>(
        () => AccountDataRepositoryImpl(locator<IWalletClient>()));
    locator
        .registerFactory<BackupSyncRepository>(() => BackupSyncRepositoryImpl(
              locator<IWalletClient>(),
              locator<INetworkWrapper>(),
            ));
    locator.registerFactory<ImportBackupUseCase>(() => ImportBackupUseCase(
          locator<BackupSyncRepository>(),
          locator<RefreshWalletBalanceUseCase>(),
        ));
    locator.registerFactory<ExportBackupUseCase>(
        () => ExportBackupUseCase(locator<BackupSyncRepository>()));
    locator.registerFactory<ExportAccountDataUseCase>(
        () => ExportAccountDataUseCase(locator<AccountDataRepository>()));
    locator.registerFactory<ImportAccountDataUseCase>(
        () => ImportAccountDataUseCase(locator<AccountDataRepository>()));
  }
}
