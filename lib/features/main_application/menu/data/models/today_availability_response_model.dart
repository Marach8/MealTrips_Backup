class TodayAvailabilityResponseModel {
  final bool? success;
  final String? message;
  final OpeningHourData? data;

  TodayAvailabilityResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory TodayAvailabilityResponseModel.fromJson(Map<String, dynamic> json) {
    return TodayAvailabilityResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? OpeningHourData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}

class OpeningHourData {
  final int? vendorId;
  final String? dayOfWeek;
  final String? startTime;
  final String? endTime;
  final int? isClosed;

  OpeningHourData({
    this.vendorId,
    this.dayOfWeek,
    this.startTime,
    this.endTime,
    this.isClosed,
  });

  factory OpeningHourData.fromJson(Map<String, dynamic> json) {
    return OpeningHourData(
      vendorId: json['vendor_id'] as int?,
      dayOfWeek: json['day_of_week'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      isClosed: json['is_closed'] as int?,
    );
  }
}
