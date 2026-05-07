import 'package:justpay/features/transactions/data/datasources/transaction_history_remote_data_source.dart';
import 'package:justpay/features/transactions/data/mappers/transaction_history_mapper.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_snapshot.dart';
import 'package:justpay/features/transactions/domain/repositories/transaction_history_repository.dart';
import 'package:justpay/features/transactions/domain/repositories/transaction_history_snapshot_repository.dart';
import 'package:justpay/features/transactions/domain/services/transaction_notification_queue_service.dart';
import 'package:rxdart/rxdart.dart';

class TransactionHistoryRepositoryImpl implements TransactionHistoryRepository {
  final TransactionHistoryRemoteDataSource _remoteDataSource;
  final TransactionHistorySnapshotRepository _snapshotRepository;
  final TransactionHistoryMapper _mapper;
  final TransactionNotificationQueueService _notificationQueueService;

  final BehaviorSubject<Map<String, TransactionHistoryDetails>> _history =
      BehaviorSubject.seeded({});

  TransactionHistoryRepositoryImpl(
    this._remoteDataSource,
    this._snapshotRepository,
    this._mapper,
    this._notificationQueueService,
  );

  @override
  Stream<List<TransactionHistoryDetails>> get history =>
      _history.stream.map((event) => event.values.toList());

  @override
  Future<void> loadHistory(int from, int count) async {
    final historyJson = _remoteDataSource.getHistoryJson(from, count);
    final snapshotId = _snapshotId(from, count);
    final historyHash = _remoteDataSource.hash(historyJson);
    final storedSnapshot = await _snapshotRepository.get(snapshotId);

    if (storedSnapshot != null && storedSnapshot.historyHash == historyHash) {
      _history.add(_mapper.fromJson(storedSnapshot.historyJson));
      return;
    }

    await refreshHistory(from, count);
  }

  @override
  Future<void> refreshHistory(int from, int count) async {
    final historyJson = _remoteDataSource.getHistoryJson(from, count);
    final mappedHistory = _mapper.fromJson(historyJson);

    for (final transaction in mappedHistory.values) {
      _notificationQueueService.createNotification(transaction);
    }

    _history.add(mappedHistory);
    await _snapshotRepository.save(
      TransactionHistorySnapshot(
        id: _snapshotId(from, count),
        historyHash: _remoteDataSource.hash(historyJson),
        historyJson: historyJson,
      ),
    );
  }

  String _snapshotId(int from, int count) => 'history:$from:$count';

  @override
  Future<void> clear() async {
    _history.add({});
    await _snapshotRepository.clear();
  }
}
