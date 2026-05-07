import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:justpay/features/receive/data/datasources/payment_request_local_data_source.dart';
import 'package:justpay/features/receive/data/extensions/payment_request_model_ext.dart';
import 'package:justpay/features/receive/data/models/payment_request_model.dart';
import 'package:justpay/features/receive/domain/entities/payment_request_entity.dart';
import 'package:justpay/features/receive/domain/repositories/payment_request_repository.dart';
import 'package:justpay/core/constants/constants.dart';
import 'package:justpay/features/receive/constants/constants.dart';
import 'package:rxdart/rxdart.dart';
import 'package:justpay/core/wallet/wallet_client.dart';

class PaymentRequestRepositoryImpl implements PaymentRequestRepository {
  final PaymentRequestLocalDataSource dbProvider;
  final IWalletClient walletApi;

  final BehaviorSubject<Map<String, PaymentRequestModel>> _entityController =
      BehaviorSubject.seeded({});

  PaymentRequestRepositoryImpl(
    this.dbProvider, {
    required this.walletApi,
  });

  @override
  Stream<void> get changes => _entityController.stream.map((_) {});

  Map<String, PaymentRequestEntity> get data => {
        for (final entry in _entityController.value.entries)
          entry.key: entry.value.toEntity(),
      };

  void create(PaymentRequestEntity entity) {
    final dataValue =
        Map<String, PaymentRequestModel>.from(_entityController.value)
          ..update(entity.id, (_) => entity.toModel(),
              ifAbsent: () => entity.toModel());
    _entityController.add(dataValue);
    dbProvider.create(entity.toModel());
  }

  void update(PaymentRequestEntity entity) {
    final dataValue =
        Map<String, PaymentRequestModel>.from(_entityController.value)
          ..update(entity.id, (_) => entity.toModel(),
              ifAbsent: () => entity.toModel());
    _entityController.add(dataValue);
    dbProvider.update(entity.toModel());
  }

  void delete(String id) {
    final dataValue =
        Map<String, PaymentRequestModel>.from(_entityController.value)
          ..remove(id);
    _entityController.add(dataValue);
    dbProvider.delete(id);
  }

  @override
  void deleteAllByParent(String id) {
    final toDelete =
        data.values.where((value) => value.parentId == id).toList();
    for (final entity in toDelete) {
      delete(entity.id);
    }
  }

  @override
  PaymentRequestEntity? createRequest({
    required String walletId,
    required String label,
    double amount = 0.0,
    int timeOutMillis = requestTimeOutMillis,
    String currencyName = tgnCurrencyName,
  }) {
    try {
      final Uint8List invoice = walletApi.createInvoice(label, amount);
      final DateTime creationTime = DateTime.now().toUtc();
      final DateTime expirationTime = DateTime.fromMillisecondsSinceEpoch(
        creationTime.millisecondsSinceEpoch + timeOutMillis,
      ).toUtc();

      final entity = PaymentRequestModel(
        id: sha1.convert(invoice).toString(),
        parentId: walletId,
        invoiceBase64: base64UrlEncode(invoice),
        createdAt: creationTime.toIso8601String(),
        expiresAt: expirationTime.toIso8601String(),
        status: PaymentRequestStatus.pending,
        currencyName: currencyName,
      );

      create(entity.toEntity());
      return entity.toEntity();
    } catch (_) {
      return null;
    }
  }

  @override
  Stream<PaymentRequestEntity?> watchLastPendingRequest(String parentId) {
    return _entityController.stream.transform(
      StreamTransformer<Map<String, PaymentRequestModel>,
          PaymentRequestEntity?>.fromHandlers(
        handleData: (requests, sink) {
          if (requests.isEmpty) {
            sink.add(null);
            return;
          }

          final filtered = requests.values
              .where((r) =>
                  r.parentId == parentId &&
                  r.status == PaymentRequestStatus.pending)
              .toList();

          if (filtered.isEmpty) {
            sink.add(null);
            return;
          }

          filtered.sort((a, b) {
            final firstRequestEstimate =
                DateTime.parse(b.createdAt).millisecondsSinceEpoch;
            final secondRequestEstimate =
                DateTime.parse(a.createdAt).millisecondsSinceEpoch;
            return firstRequestEstimate.compareTo(secondRequestEstimate);
          });

          sink.add(filtered.first.toEntity());
        },
      ),
    );
  }

  @override
  Future<void> populate() async {
    final entities = await dbProvider.load();
    _entityController.add({
      for (final entity in entities) entity.id: entity,
    });
  }

  void dispose() {
    _entityController.add({});
  }
}
