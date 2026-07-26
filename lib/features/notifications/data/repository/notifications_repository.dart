import 'package:project_setup/features/notifications/data/models/request/notification_list_request_entity.dart';
import 'package:project_setup/features/notifications/data/models/response/notification_list_response_entity.dart';
import 'package:project_setup/network/api_client.dart';
import 'package:project_setup/network/api_exceptions.dart';

class NotificationsRepository {
  static NotificationsRepository? _instance;
  final ApiClient _apiClient = ApiClient.instance;

  NotificationsRepository._internal();

  factory NotificationsRepository() {
    _instance ??= NotificationsRepository._internal();
    return _instance!;
  }

  static NotificationsRepository get instance =>
      _instance ??= NotificationsRepository._internal();

  Future<NotificationListResponseEntity> getNotificationList({
    required NotificationListRequestEntity request,
  }) async {
    try {
      final queryParams = request.toJson();
      queryParams.removeWhere((key, value) => value == null || value.toString().isEmpty);

      // In production, we would call the API:
      /*
      final response = await _apiClient.request(
        path: "api/notifications",
        method: RequestMethod.get,
        queryParameters: queryParams,
      );
      return NotificationListResponseEntity.fromJson(response);
      */

      // Mock response flow for testing inside the skeleton:
      final now = DateTime.now();
      final mockData = NotificationListResponseEntity()
        ..total = 8
        ..records = [
          NotificationListResponseRecords()
            ..id = '1'
            ..title = 'Mortgage Renewal Due Soon'
            ..message = 'Your mortgage for 8 Canongate, Edinburgh is due for renewal in 90 days.'
            ..isRead = false
            ..createdat = now.toIso8601String()
            ..updatedat = '2026-07-02T10:00:00Z',
          NotificationListResponseRecords()
            ..id = '2'
            ..title = 'New Market Insight Available'
            ..message = 'The latest market update for Manchester has been published.'
            ..isRead = false
            ..createdat = now.subtract(const Duration(minutes: 25)).toIso8601String()
            ..updatedat = '2026-07-02T09:35:00Z',
          NotificationListResponseRecords()
            ..id = '3'
            ..title = 'Compliance Reminder'
            ..message = 'Gas Safety Certificate for Manchester City Apartment expires in 14 days.'
            ..isRead = false
            ..createdat = now.subtract(const Duration(hours: 1)).toIso8601String()
            ..updatedat = '2026-07-02T09:00:00Z',
          NotificationListResponseRecords()
            ..id = '4'
            ..title = 'Rental Income Received'
            ..message = 'Rental payment of £2,100 received for 14 Montague Street.'
            ..isRead = true
            ..createdat = now.subtract(const Duration(hours: 14)).toIso8601String()
            ..updatedat = '2026-07-01T20:00:00Z',
          NotificationListResponseRecords()
            ..id = '5'
            ..title = 'New Message Team'
            ..message = 'You have received a new message regarding your portfolio.'
            ..isRead = true
            ..createdat = now.subtract(const Duration(hours: 20)).toIso8601String()
            ..updatedat = '2026-07-01T14:00:00Z',
          NotificationListResponseRecords()
            ..id = '6'
            ..title = 'Banking Account Connected'
            ..message = 'Your linked bank account has been connected successfully.'
            ..isRead = true
            ..createdat = now.subtract(const Duration(days: 1)).toIso8601String()
            ..updatedat = '2026-07-01T10:00:00Z',
          NotificationListResponseRecords()
            ..id = '7'
            ..title = 'Tenancy Renewal Required'
            ..message = 'The tenancy for 14 Montague Street is approaching renewal.'
            ..isRead = true
            ..createdat = now.subtract(const Duration(days: 2)).toIso8601String()
            ..updatedat = '2026-06-30T10:00:00Z',
          NotificationListResponseRecords()
            ..id = '8'
            ..title = 'Portfolio Statement Available'
            ..message = 'Your March 2026 Portfolio Statement is ready to view.'
            ..isRead = true
            ..createdat = now.subtract(const Duration(days: 3)).toIso8601String()
            ..updatedat = '2026-06-29T10:00:00Z',
        ];

      return mockData;
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
