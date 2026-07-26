import 'package:project_setup/core/constants/date_formats.dart';
import 'package:project_setup/features/notifications/data/models/response/notification_list_response_entity.dart';

extension NotificationRecordsX on List<NotificationListResponseRecords> {
  Map<String, List<NotificationListResponseRecords>> get groupedByDate {
    final Map<String, List<NotificationListResponseRecords>> grouped = {};

    for (final record in this) {
      if (record.createdat == null) continue;
      
      final DateTime date = DateTime.tryParse(record.createdat!) ?? DateTime.now();
      final key = _formatSectionDate(date);

      if (!grouped.containsKey(key)) {
        grouped[key] = [];
      }

      grouped[key]!.add(record);
    }

    return grouped;
  }

  String _formatSectionDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final target = DateTime(date.year, date.month, date.day);

    if (target == today) return "Today";
    if (target == yesterday) return "Yesterday";

    return formatDate(target, AppDateFormats.displayVerboseDate);
  }
}
