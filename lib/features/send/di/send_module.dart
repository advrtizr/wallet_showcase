import 'package:get_it/get_it.dart';
import 'package:justpay/features/send/data/datasources/payment_transfer_remote_data_source.dart';
import 'package:justpay/features/send/data/repositories/payment_repository_impl.dart';
import 'package:justpay/features/send/domain/repositories/payment_repository.dart';
import 'package:justpay/features/send/domain/usecases/get_payment_info_usecase.dart';
import 'package:justpay/features/send/domain/usecases/open_send_flow_usecase.dart';
import 'package:justpay/features/send/domain/usecases/send_payment_usecase.dart';
import 'package:justpay/core/network/network_wrapper.dart';
import 'package:justpay/core/wallet/wallet_client.dart';
import 'package:justpay/features/wallet/domain/usecases/get_current_wallet_usecase.dart';

class SendModule {
  const SendModule._();

  static void registerDependencies(GetIt locator) {
    locator.registerLazySingleton<PaymentTransferRemoteDataSource>(
        () => PaymentTransferRemoteDataSource(
              locator<IWalletClient>(),
              locator<INetworkWrapper>(),
            ));
    locator.registerLazySingleton<GetPaymentInfoUseCase>(
        () => GetPaymentInfoUseCase(
              locator<IWalletClient>(),
            ));
    locator.registerLazySingleton<OpenSendFlowUseCase>(
      () => OpenSendFlowUseCase(
        locator<GetCurrentWalletUseCase>(),
      ),
    );
    locator.registerLazySingleton<PaymentRepository>(() =>
        PaymentRepositoryImpl(locator<PaymentTransferRemoteDataSource>()));
    locator.registerLazySingleton<SendPaymentUseCase>(
        () => SendPaymentUseCase(locator<PaymentRepository>()));
  }
}
