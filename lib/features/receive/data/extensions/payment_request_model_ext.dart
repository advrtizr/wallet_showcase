import 'package:justpay/features/receive/data/models/payment_request_model.dart';
import '../../domain/entities/payment_request_entity.dart';

extension PaymentRequestModelExt on PaymentRequestModel {
  static PaymentRequestModel init() {
    return PaymentRequestModel(
      parentId: '',
      invoiceBase64: '',
      createdAt: '',
      expiresAt: '',
      currencyName: '',
      status: PaymentRequestStatus.pending,
    );
  }

  bool isEmpty() {
    return parentId.isEmpty &&
        invoiceBase64.isEmpty &&
        createdAt.isEmpty &&
        expiresAt.isEmpty &&
        currencyName.isEmpty &&
        status == PaymentRequestStatus.pending;
  }

  PaymentRequestModel copyWith({
    String? id,
    String? parentId,
    String? invoiceBase64,
    String? createdAt,
    String? expiresAt,
    String? currencyName,
    PaymentRequestStatus? status,
  }) {
    return PaymentRequestModel(
      id: id ?? this.id,
      parentId: parentId ?? this.parentId,
      invoiceBase64: invoiceBase64 ?? this.invoiceBase64,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      currencyName: currencyName ?? this.currencyName,
      status: status ?? this.status,
    );
  }

  PaymentRequestEntity toEntity() {
    return PaymentRequestEntity(
      id: id,
      parentId: parentId,
      invoiceBase64: invoiceBase64,
      createdAt: createdAt,
      expiresAt: expiresAt,
      currencyName: currencyName,
      status: status,
    );
  }
}

extension PaymentRequestEntityExt on PaymentRequestEntity {
  PaymentRequestModel toModel() {
    return PaymentRequestModel(
      id: id,
      parentId: parentId,
      invoiceBase64: invoiceBase64,
      createdAt: createdAt,
      expiresAt: expiresAt,
      currencyName: currencyName,
      status: status,
    );
  }
}
