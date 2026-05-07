import 'package:justpay/core/widgets/feedback/notification_bar.dart';

const String transactionStoreName = 'transactions';

const Map<String, NotificationType> socketNotificationMapper = {
  'InvoiceResolved': NotificationType.received,
  'ContractResolved': NotificationType.sent,
  'ContractFailed': NotificationType.error,
};
