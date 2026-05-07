enum PaymentRequestStatus { pending, removed }

class PaymentRequestEntity {
  final String id;
  final String parentId;
  final String invoiceBase64;
  final String createdAt;
  final String expiresAt;
  final String currencyName;
  final PaymentRequestStatus status;

  const PaymentRequestEntity({
    required this.id,
    required this.parentId,
    required this.invoiceBase64,
    required this.createdAt,
    required this.expiresAt,
    required this.currencyName,
    required this.status,
  });
}
