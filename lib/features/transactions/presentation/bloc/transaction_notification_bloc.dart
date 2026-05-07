import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:justpay/features/transactions/domain/entities/transaction_notification_event.dart';
import 'package:justpay/core/widgets/feedback/notification_bar.dart';
import 'package:justpay/features/transactions/domain/services/transaction_notification_queue_service.dart';

/// Event.
abstract class TransactionNotificationEventAction {
  const TransactionNotificationEventAction();
}

class ListenTransactionNotifications
    extends TransactionNotificationEventAction {
  const ListenTransactionNotifications();
}

class _ShowTransactionNotification extends TransactionNotificationEventAction {
  const _ShowTransactionNotification(
    this.title,
    this.description,
    this.type,
  );

  final String title;
  final String description;
  final NotificationType type;
}

/// State.
abstract class TransactionNotificationState extends Equatable {
  const TransactionNotificationState();

  @override
  List<Object?> get props => [];
}

class TransactionNotificationInitial extends TransactionNotificationState {
  const TransactionNotificationInitial();
}

class TransactionNotificationShown extends TransactionNotificationState {
  const TransactionNotificationShown(
    this.title,
    this.description,
    this.type,
  );

  final String title;
  final String description;
  final NotificationType type;

  @override
  List<Object?> get props => [title, description, type];
}

/// Bloc.
class TransactionNotificationBloc extends Bloc<
    TransactionNotificationEventAction, TransactionNotificationState> {
  final TransactionNotificationQueueService _notificationQueueService;

  StreamSubscription? _notificationSubscription;

  TransactionNotificationBloc(this._notificationQueueService)
      : super(const TransactionNotificationInitial()) {
    _setupEvents();
  }

  void _setupEvents() {
    on<ListenTransactionNotifications>(_onListenNotifications);
    on<_ShowTransactionNotification>(_onUpdateNotification);
  }

  void _onUpdateNotification(_ShowTransactionNotification event,
      Emitter<TransactionNotificationState> emit) {
    emit(TransactionNotificationShown(
      event.title,
      event.description,
      event.type,
    ));
    emit(const TransactionNotificationInitial());
  }

  FutureOr<void> _onListenNotifications(ListenTransactionNotifications event,
      Emitter<TransactionNotificationState> emit) async {
    _notificationSubscription?.cancel();
    _notificationSubscription = _notificationQueueService.notification.listen((
      notificationEvent,
    ) {
      add(_ShowTransactionNotification(
        '',
        notificationEvent.body,
        _mapNotificationType(notificationEvent.kind),
      ));
    });
  }

  @override
  Future<void> close() {
    _notificationSubscription?.cancel();
    return super.close();
  }

  NotificationType _mapNotificationType(TransactionNotificationKind kind) {
    switch (kind) {
      case TransactionNotificationKind.received:
        return NotificationType.received;
      case TransactionNotificationKind.sent:
        return NotificationType.sent;
      case TransactionNotificationKind.failed:
        return NotificationType.error;
    }
  }
}
