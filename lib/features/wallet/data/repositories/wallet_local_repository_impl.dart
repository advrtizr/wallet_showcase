import 'package:justpay/features/wallet/data/datasources/wallet_local_data_source.dart';
import 'package:justpay/features/wallet/domain/entities/wallet_entity.dart';
import 'package:justpay/features/wallet/domain/repositories/wallet_local_repository.dart';

import '../models/wallet_model.dart';

class WalletLocalRepositoryImpl implements WalletLocalRepository {
  final WalletLocalDataSource _localDataSource;

  const WalletLocalRepositoryImpl(this._localDataSource);

  @override
  Future<void> create(WalletEntity entity) {
    return _localDataSource.create(WalletModel.fromEntity(entity));
  }

  @override
  Future<void> update(WalletEntity entity) {
    return _localDataSource.update(WalletModel.fromEntity(entity));
  }

  @override
  Future<WalletEntity?> get(String id) async {
    final map = await _localDataSource.get(id);
    if (map == null) {
      return null;
    }
    return _localDataSource.fromMap(map);
  }

  @override
  Future<void> delete(String id) {
    return _localDataSource.delete(id);
  }
}
