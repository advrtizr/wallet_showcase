import 'package:uuid/uuid.dart';
import 'package:justpay/features/receive/domain/entities/payment_request_entity.dart';

import '../../../../core/utils/typedefs.dart';

class PaymentRequestModel {
  final String id;
  final String parentId;
  final String invoiceBase64;
  final String createdAt;
  final String expiresAt;
  final String currencyName;
  final PaymentRequestStatus status;

  PaymentRequestModel({
    String? id,
    required this.parentId,
    required this.invoiceBase64,
    required this.createdAt,
    required this.expiresAt,
    required this.currencyName,
    required this.status,
  }) : id = id ?? const Uuid().v4();

  DataMap toMap() => {
        "id": this.id,
        "parentId": this.parentId,
        "invoiceBase64": this.invoiceBase64,
        "createdAt": this.createdAt,
        "expiresAt": this.expiresAt,
        "currencyName": this.currencyName,
        "status": this.status.toString().split('.').last,
      };

  factory PaymentRequestModel.fromMap(DataMap json) => PaymentRequestModel(
        id: json["id"],
        parentId: json["parentId"],
        invoiceBase64: json["invoiceBase64"],
        createdAt: json["createdAt"],
        expiresAt: json["expiresAt"],
        currencyName: json["currencyName"],
        status: PaymentRequestStatus.values.firstWhere((e) => e.toString() == 'PaymentRequestStatus.' + json["status"]),
      );

  @override
  String toString() {
    return 'PaymentRequestEntity: {id: $id, parentId: $parentId, createdAt: $createdAt, expiresAt: $expiresAt, status: $status, currencyCode: $currencyName}';
  }
}
