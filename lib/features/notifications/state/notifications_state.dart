import 'package:equatable/equatable.dart';
import 'package:project_setup/network/api_exceptions.dart';
import 'package:project_setup/features/notifications/data/models/response/notification_list_response_entity.dart';

abstract class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object?> get props => [];
}

class NotificationsInitial extends NotificationsState {}

class NotificationsLoading extends NotificationsState {}

class NotificationsLoaded extends NotificationsState {
  final List<NotificationListResponseRecords>? notifications;
  final bool hasReachedMax;
  final bool isFetchingMore;

  const NotificationsLoaded({
    required this.notifications,
    this.hasReachedMax = false,
    this.isFetchingMore = false,
  });

  NotificationsLoaded copyWith({
    List<NotificationListResponseRecords>? notifications,
    bool? hasReachedMax,
    bool? isFetchingMore,
  }) {
    return NotificationsLoaded(
      notifications: notifications ?? this.notifications,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isFetchingMore: isFetchingMore ?? this.isFetchingMore,
    );
  }

  @override
  List<Object?> get props => [notifications, hasReachedMax, isFetchingMore];
}

class NotificationsError extends NotificationsState {
  final ApiException error;
  const NotificationsError(this.error);

  @override
  List<Object?> get props => [error];
}
