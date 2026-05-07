import 'package:get_it/get_it.dart';
import 'package:justpay/data/database/app_database.dart';
import 'package:justpay/data/database/db_store_wrapper.dart';
import 'package:justpay/features/receive/data/datasources/payment_request_local_data_source.dart';
import 'package:justpay/features/receive/data/repositories/payment_request_repository_impl.dart';
import 'package:justpay/features/receive/domain/repositories/payment_request_repository.dart';
import 'package:justpay/features/receive/domain/usecases/create_payment_request_usecase.dart';
import 'package:justpay/features/receive/domain/usecases/delete_wallet_payment_requests_usecase.dart';
import 'package:justpay/features/receive/domain/usecases/get_last_payment_request_usecase.dart';
import 'package:justpay/features/receive/constants/constants.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class ReceiveModule {
  const ReceiveModule._();

  static void registerDependencies(GetIt locator) {
    locator.registerLazySingleton<PaymentRequestLocalDataSource>(
        () => PaymentRequestLocalDataSource(
              locator<AppDatabase>(),
              DBStoreWrapper(paymentRequestStoreName),
            ));
    locator.registerLazySingleton<PaymentRequestRepository>(
        () => PaymentRequestRepositoryImpl(
              locator<PaymentRequestLocalDataSource>(),
              walletApi: locator<IWalletClient>(),
            ));
    locator.registerLazySingleton<CreatePaymentRequestUseCase>(
        () => CreatePaymentRequestUseCase(locator<PaymentRequestRepository>()));
    locator.registerLazySingleton<GetLastPaymentRequestUseCase>(() =>
        GetLastPaymentRequestUseCase(locator<PaymentRequestRepository>()));
    locator.registerLazySingleton<DeleteWalletPaymentRequestsUseCase>(
      () => DeleteWalletPaymentRequestsUseCase(
        locator<PaymentRequestRepository>(),
      ),
    );
  }
}
