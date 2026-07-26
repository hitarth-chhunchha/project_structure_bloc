import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_setup/network/api_exceptions.dart';
import 'package:project_setup/features/notifications/data/models/request/notification_list_request_entity.dart';
import 'package:project_setup/features/notifications/data/models/response/notification_list_response_entity.dart';
import 'package:project_setup/features/notifications/data/repository/notifications_repository.dart';
import 'package:project_setup/features/notifications/state/notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationsRepository _notificationsRepository = NotificationsRepository.instance;

  NotificationsCubit() : super(NotificationsInitial());

  List<NotificationListResponseRecords> allNotifications = [];
  final int _limit = 10;
  int _skip = 0;
  bool _hasReachedMax = false;
  bool _isFetching = false;

  Future<void> fetchNotifications({bool refresh = false}) async {
    if (_isFetching) return;

    if (refresh) {
      _skip = 0;
      _hasReachedMax = false;
      allNotifications.clear();
      emit(NotificationsLoading());
    } else if (_hasReachedMax) {
      return;
    } else if (state is NotificationsLoaded) {
      emit((state as NotificationsLoaded).copyWith(isFetchingMore: true));
    }

    _isFetching = true;

    try {
      final request = NotificationListRequestEntity()
        ..limit = _limit.toString()
        ..skip = _skip.toString()
        ..needCount = true;

      final response = await _notificationsRepository.getNotificationList(request: request);
      final newNotifications = response.records ?? [];

      if (newNotifications.length < _limit) {
        _hasReachedMax = true;
      }

      allNotifications.addAll(newNotifications);
      _skip += _limit;
      _isFetching = false;

      emit(
        NotificationsLoaded(
          notifications: List.from(allNotifications),
          hasReachedMax: _hasReachedMax,
          isFetchingMore: false,
        ),
      );
    } on ApiException catch (e) {
      _isFetching = false;
      emit(NotificationsError(e));
    } catch (e) {
      _isFetching = false;
      emit(NotificationsError(ApiException(message: e.toString())));
    }
  }
}
