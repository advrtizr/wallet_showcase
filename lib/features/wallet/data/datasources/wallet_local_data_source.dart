import 'package:justpay/core/utils/typedefs.dart';
import 'package:justpay/data/database/app_database.dart';
import 'package:justpay/data/database/base_local_data_source.dart';
import 'package:justpay/data/database/db_store_wrapper.dart';
import 'package:justpay/features/wallet/data/models/wallet_model.dart';

class WalletLocalDataSource extends BaseLocalDataSource<WalletModel> {
  WalletLocalDataSource(AppDatabase appDatabase, DBStoreWrapper dbStoreWrapper)
      : super(appDatabase, dbStoreWrapper);

  @override
  WalletModel fromMap(Map<String, dynamic> json) {
    return WalletModel.fromMap(json);
  }

  @override
  String getId(WalletModel model) => model.id;

  @override
  DataMap toMap(WalletModel model) => model.toMap();
}
