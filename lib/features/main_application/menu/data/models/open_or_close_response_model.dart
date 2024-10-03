class OpenOrClosedResponseModel {
  final bool? success;
  final String? message;
  final BusinessData? data;

  OpenOrClosedResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory OpenOrClosedResponseModel.fromJson(Map<String, dynamic> json) {
    return OpenOrClosedResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? BusinessData.fromJson(json['data']) : null,
    );
  }
}

class BusinessData {
  final int? id;
  final String? vendorId;
  final String? dayOfWeek;
  final String? startTime;
  final String? endTime;
  final bool? isClosed;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  BusinessData({
    this.id,
    this.vendorId,
    this.dayOfWeek,
    this.startTime,
    this.endTime,
    this.isClosed,
    this.createdAt,
    this.updatedAt,
  });

  factory BusinessData.fromJson(Map<String, dynamic> json) {
    return BusinessData(
      id: json['id'] as int?,
      vendorId: json['vendor_id'] as String?,
      dayOfWeek: json['day_of_week'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      isClosed: json['is_closed'] as bool?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }
}