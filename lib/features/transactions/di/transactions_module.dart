import 'package:get_it/get_it.dart';
import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/data/database/app_database.dart';
import 'package:justpay/data/database/db_store_wrapper.dart';
import 'package:justpay/features/transactions/data/datasources/transaction_history_local_data_source.dart';
import 'package:justpay/features/transactions/data/datasources/transaction_history_remote_data_source.dart';
import 'package:justpay/features/transactions/data/mappers/transaction_history_mapper.dart';
import 'package:justpay/features/transactions/data/repositories/transaction_history_repository_impl.dart';
import 'package:justpay/features/transactions/data/repositories/transaction_history_snapshot_repository_impl.dart';
import 'package:justpay/features/transactions/domain/repositories/transaction_history_repository.dart';
import 'package:justpay/features/transactions/domain/repositories/transaction_history_snapshot_repository.dart';
import 'package:justpay/features/transactions/domain/services/transaction_notification_queue_service.dart';
import 'package:justpay/features/transactions/domain/usecases/clear_transaction_history_usecase.dart';
import 'package:justpay/features/transactions/domain/usecases/load_transaction_history_usecase.dart';
import 'package:justpay/features/transactions/constants/constants.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class TransactionsModule {
  const TransactionsModule._();

  static void registerDependencies(GetIt locator) {
    locator.registerLazySingleton<TransactionNotificationQueueService>(
      () => TransactionNotificationQueueService(),
    );
    locator.registerLazySingleton<TransactionHistoryLocalDataSource>(
      () => TransactionHistoryLocalDataSource(
        locator<AppDatabase>(),
        DBStoreWrapper(transactionStoreName),
      ),
    );
    locator.registerLazySingleton<TransactionHistorySnapshotRepository>(
      () => TransactionHistorySnapshotRepositoryImpl(
        locator<TransactionHistoryLocalDataSource>(),
      ),
    );
    locator.registerLazySingleton<TransactionHistoryRemoteDataSource>(
      () => TransactionHistoryRemoteDataSource(locator<IWalletClient>()),
    );
    locator.registerLazySingleton<TransactionHistoryMapper>(
      () => TransactionHistoryMapper(locator<IRemoteConfigService>()),
    );
    locator.registerLazySingleton<TransactionHistoryRepository>(
      () => TransactionHistoryRepositoryImpl(
        locator<TransactionHistoryRemoteDataSource>(),
        locator<TransactionHistorySnapshotRepository>(),
        locator<TransactionHistoryMapper>(),
        locator<TransactionNotificationQueueService>(),
      ),
    );
    locator.registerLazySingleton<LoadTransactionHistoryUseCase>(
      () => LoadTransactionHistoryUseCase(
          locator<TransactionHistoryRepository>()),
    );
    locator.registerLazySingleton<ClearTransactionHistoryUseCase>(
      () => ClearTransactionHistoryUseCase(
        locator<TransactionHistoryRepository>(),
      ),
    );
  }
}
