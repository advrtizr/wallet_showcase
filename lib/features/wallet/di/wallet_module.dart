import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:justpay/core/network/network_wrapper.dart';
import 'package:justpay/data/database/app_database.dart';
import 'package:justpay/data/database/db_store_wrapper.dart';
import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/features/connectivity/domain/services/connection_status_service.dart';
import 'package:justpay/features/wallet/data/datasources/wallet_local_data_source.dart';
import 'package:justpay/features/wallet/data/repositories/wallet_lifecycle_repository_impl.dart';
import 'package:justpay/features/wallet/data/repositories/wallet_local_repository_impl.dart';
import 'package:justpay/features/wallet/data/repositories/wallet_state_repository_impl.dart';
import 'package:justpay/features/wallet/data/services/wallet_lifecycle_service.dart';
import 'package:justpay/features/wallet/data/services/pending_contracts_tracker_service.dart';
import 'package:justpay/features/wallet/data/services/wallet_remote_update_service.dart';
import 'package:justpay/features/wallet/data/services/wallet_state_coordinator_service.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_state_repository.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_lifecycle_repository.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_local_repository.dart';
import 'package:justpay/features/wallet/domain/services/balance_service.dart';
import 'package:justpay/features/wallet/domain/usecases/has_wallet_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/get_current_wallet_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_current_wallet_balances_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/persist_wallet_state_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/refresh_wallet_balance_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/sync_wallet_usecase.dart';
import 'package:justpay/features/wallet/domain/usecases/track_pending_contract_usecase.dart';
import 'package:justpay/core/wallet/wallet_client.dart';
import 'package:justpay/core/platform/path_provider.dart';
import 'package:justpay/core/storage/secure_storage_provider.dart';
import 'package:justpay/features/wallet/constants/constants.dart';

class WalletModule {
  const WalletModule._();

  static void registerDependencies(GetIt locator) {
    locator.registerLazySingleton<WalletLocalDataSource>(
        () => WalletLocalDataSource(
              locator<AppDatabase>(),
              DBStoreWrapper(cryptoWalletStoreName),
            ));
    locator.registerLazySingleton<WalletLocalRepository>(
        () => WalletLocalRepositoryImpl(locator<WalletLocalDataSource>()));
    locator.registerLazySingleton<BalanceService>(
        () => BalanceService(locator<IWalletClient>()));
    locator.registerLazySingleton<WalletRemoteUpdateService>(() =>
        WalletRemoteUpdateService(
            locator<IWalletClient>(), locator<INetworkWrapper>()));
    locator.registerLazySingleton<WalletLifecycleService>(() =>
        WalletLifecycleService(
          locator<IWalletClient>(),
          PathProvider(),
          SecureStorageProvider(const FlutterSecureStorage()),
        ));
    locator.registerLazySingleton<PendingContractsTrackerService>(
        () => PendingContractsTrackerService(
              locator<IWalletClient>(),
              locator<INetworkWrapper>(),
              locator<IRemoteConfigService>(),
            ));
    locator.registerLazySingleton<WalletStateCoordinatorService>(
      () => WalletStateCoordinatorService(
        locator<WalletLocalRepository>(),
        locator<BalanceService>(),
        locator<WalletRemoteUpdateService>(),
        locator<PendingContractsTrackerService>(),
      ),
    );
    locator.registerLazySingleton<WalletLifecycleRepository>(
      () => WalletLifecycleRepositoryImpl(
        locator<WalletStateCoordinatorService>(),
        locator<WalletLifecycleService>(),
        locator<WalletLocalRepository>(),
      ),
    );
    locator.registerLazySingleton<WalletStateRepository>(
      () => WalletStateRepositoryImpl(
        locator<WalletLifecycleRepository>(),
        locator<WalletStateCoordinatorService>(),
      ),
    );
    locator.registerLazySingleton<HasWalletUseCase>(
        () => HasWalletUseCase(locator<WalletStateRepository>()));
    locator.registerLazySingleton<GetCurrentWalletUseCase>(
        () => GetCurrentWalletUseCase(locator<WalletStateRepository>()));
    locator.registerLazySingleton<RefreshWalletBalanceUseCase>(
        () => RefreshWalletBalanceUseCase(locator<WalletStateRepository>()));
    locator.registerLazySingleton<PersistWalletStateUseCase>(
        () => PersistWalletStateUseCase(locator<WalletStateRepository>()));
    locator.registerLazySingleton<PersistCurrentWalletBalancesUseCase>(
        () => PersistCurrentWalletBalancesUseCase(
              locator<RefreshWalletBalanceUseCase>(),
              locator<GetCurrentWalletUseCase>(),
              locator<PersistWalletStateUseCase>(),
            ));
    locator.registerLazySingleton<TrackPendingContractUseCase>(() =>
        TrackPendingContractUseCase(locator<PendingContractsTrackerService>()));
    locator.registerLazySingleton<SyncWalletUseCase>(() => SyncWalletUseCase(
          locator<WalletStateRepository>(),
          locator<ConnectionStatusService>(),
        ));
  }
}
