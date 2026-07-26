import 'dart:convert';

class NotificationListResponseEntity {
  int? total;
  List<NotificationListResponseRecords>? records;

  NotificationListResponseEntity({this.total, this.records});

  factory NotificationListResponseEntity.fromJson(Map<String, dynamic> json) {
    return NotificationListResponseEntity(
      total: json['total'] as int?,
      records: (json['records'] as List?)
          ?.map((e) => NotificationListResponseRecords.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'total': total,
        'records': records?.map((e) => e.toJson()).toList(),
      };

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}

class NotificationListResponseRecords {
  String? id;
  String? title;
  String? message;
  bool? isRead;
  String? createdat;
  String? updatedat;

  NotificationListResponseRecords({
    this.id,
    this.title,
    this.message,
    this.isRead,
    this.createdat,
    this.updatedat,
  });

  factory NotificationListResponseRecords.fromJson(Map<String, dynamic> json) {
    return NotificationListResponseRecords(
      id: json['_id'] as String?,
      title: json['title'] as String?,
      message: json['message'] as String?,
      isRead: json['isRead'] as bool?,
      createdat: json['_createdAt'] as String?,
      updatedat: json['_updatedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'title': title,
        'message': message,
        'isRead': isRead,
        '_createdAt': createdat,
        '_updatedAt': updatedat,
      };

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}