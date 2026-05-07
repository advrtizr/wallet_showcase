import 'package:justpay/core/utils/typedefs.dart';
import 'package:justpay/data/database/app_database.dart';
import 'package:justpay/data/database/base_local_data_source.dart';
import 'package:justpay/data/database/db_store_wrapper.dart';
import 'package:justpay/features/receive/data/models/payment_request_model.dart';

class PaymentRequestLocalDataSource extends BaseLocalDataSource<PaymentRequestModel> {
  PaymentRequestLocalDataSource(
    AppDatabase appDatabase,
    DBStoreWrapper dbStoreWrapper,
  ) : super(appDatabase, dbStoreWrapper);

  @override
  PaymentRequestModel fromMap(DataMap map) {
    return PaymentRequestModel.fromMap(map);
  }

  @override
  String getId(PaymentRequestModel model) => model.id;

  @override
  DataMap toMap(PaymentRequestModel model) => model.toMap();
}
