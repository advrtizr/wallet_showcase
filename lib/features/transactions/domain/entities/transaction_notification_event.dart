import 'package:equatable/equatable.dart';

enum TransactionNotificationKind {
  received,
  sent,
  failed,
}

class TransactionNotificationEvent extends Equatable {
  final String body;
  final TransactionNotificationKind kind;

  const TransactionNotificationEvent({
    required this.body,
    required this.kind,
  });

  @override
  List<Object?> get props => [body, kind];
}
