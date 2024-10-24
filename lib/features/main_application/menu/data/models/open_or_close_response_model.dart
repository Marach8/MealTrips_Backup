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
  final int? vendorId;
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
      id: json['id'],
      vendorId: json['vendor_id'],
      dayOfWeek: json['day_of_week'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      isClosed: json['is_closed'],
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }
}