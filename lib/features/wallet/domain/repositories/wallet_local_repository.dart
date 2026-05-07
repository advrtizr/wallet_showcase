import '../entities/wallet_entity.dart';

abstract class WalletLocalRepository {
  Future<void> create(WalletEntity entity);

  Future<void> update(WalletEntity entity);

  Future<WalletEntity?> get(String id);

  Future<void> delete(String id);
}
