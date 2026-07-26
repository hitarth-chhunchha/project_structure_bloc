import 'dart:convert';

class NotificationListRequestEntity {
  String? limit;
  String? skip;
  bool? needCount;

  NotificationListRequestEntity({this.limit, this.skip, this.needCount});

  factory NotificationListRequestEntity.fromJson(Map<String, dynamic> json) {
    return NotificationListRequestEntity(
      limit: json['limit'] as String?,
      skip: json['skip'] as String?,
      needCount: json['needCount'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
        'limit': limit,
        'skip': skip,
        'needCount': needCount,
      };

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}
