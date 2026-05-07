import 'dart:convert';

import 'package:justpay/core/config/remote_config_service.dart';
import 'package:justpay/core/config/remote_settings.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_history_details.dart';
import 'package:justpay/features/transactions/data/models/history_item_model.dart';

class TransactionHistoryMapper {
  final IRemoteConfigService _remoteConfigService;

  const TransactionHistoryMapper(this._remoteConfigService);

  Map<String, TransactionHistoryDetails> fromJson(String historyJson) {
    final decoded = jsonDecode(historyJson);
    final items = _extractItems(decoded);
    final currentState = <String, TransactionHistoryDetails>{};

    for (final rawItem in items) {
      final item = Map<String, dynamic>.from(rawItem as Map);
      _normalizePendingStatus(item);

      final historyItem = HistoryItemModel.fromMap(item);
      currentState[historyItem.id] =
          TransactionHistoryDetails.fromHistoryItem(historyItem);
    }

    return currentState;
  }

  List<dynamic> _extractItems(dynamic decoded) {
    if (decoded is List<dynamic>) {
      return decoded;
    }

    if (decoded is! Map) {
      return const [];
    }

    final map = Map<String, dynamic>.from(decoded);
    final directItems = map['items'];
    if (directItems is List<dynamic>) {
      return directItems;
    }
    if (directItems is Map) {
      return _extractItemMaps(Map<String, dynamic>.from(directItems));
    }

    if (_looksLikeHistoryItem(map)) {
      return [map];
    }

    return _extractItemMaps(map);
  }

  List<dynamic> _extractItemMaps(Map<String, dynamic> source) {
    final items = <dynamic>[];

    for (final value in source.values) {
      if (value is List<dynamic>) {
        items.addAll(value.whereType<Map>());
        continue;
      }

      if (value is Map) {
        final nested = Map<String, dynamic>.from(value);
        if (_looksLikeHistoryItem(nested)) {
          items.add(nested);
          continue;
        }

        items.addAll(_extractItemMaps(nested));
      }
    }

    return items;
  }

  bool _looksLikeHistoryItem(Map<String, dynamic> map) {
    return map.containsKey('amount') &&
        map.containsKey('balance') &&
        map.containsKey('fee') &&
        map.containsKey('index') &&
        map.containsKey('pubkey') &&
        map.containsKey('status') &&
        map.containsKey('timestamp') &&
        map.containsKey('type');
  }

  void _normalizePendingStatus(Map<String, dynamic> item) {
    final status = item['status'];
    final timestamp = item['timestamp'];
    if (status is! List || status.length < 2) {
      return;
    }
    if (timestamp is! List || timestamp.length < 2) {
      return;
    }

    final isPending = status[1] == 0;
    if (!isPending) {
      return;
    }

    final currentTime = DateTime.now().toUtc();
    final itemTime = DateTime.parse(timestamp[1] as String);
    final timeoutString =
        _remoteConfigService.getString(RemoteString.contractExecutionTimeout);
    final contractExecutionTimeout =
        Duration(seconds: int.parse(timeoutString));
    final oldEnoughToFail = currentTime.difference(itemTime).inSeconds >
        contractExecutionTimeout.inSeconds;

    if (oldEnoughToFail) {
      status[1] = 2;
    }
  }
}
