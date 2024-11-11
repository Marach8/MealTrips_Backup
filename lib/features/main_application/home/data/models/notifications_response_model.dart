class NotificationResponseModel {
  final bool? success;
  final String? message;
  final NotificationData? data;

  NotificationResponseModel({this.success, this.message, this.data});

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) {
    return NotificationResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? NotificationData.fromJson(json['data'])
          : null,
    );
  }
}

class NotificationData {
  final int? unreadCount;
  final List<NotificationItem>? notifications;

  NotificationData({this.unreadCount, this.notifications});

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      unreadCount: json['unreadCount'] as int?,
      notifications: (json['notifications'] as List<dynamic>?)
          ?.map((item) => NotificationItem.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class NotificationItem {
  final String? id;
  final String? title;
  final String? body;
  final String? url;
  final bool? hasButton;
  final DateTime? readAt;
  final DateTime? createdAt;

  NotificationItem({
    this.id,
    this.title,
    this.body,
    this.url,
    this.hasButton,
    this.readAt,
    this.createdAt,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id'] as String?,
      title: json['title'] as String?,
      body: json['body'] as String?,
      url: json['url'] as String?,
      hasButton: (json['has_button'] as int?) == 1,
      readAt: json['read_at'] != null ? DateTime.parse(json['read_at']) : null,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
    );
  }
}