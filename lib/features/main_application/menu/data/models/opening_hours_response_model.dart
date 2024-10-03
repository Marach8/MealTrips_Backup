class WorkingPeriodsResponseModel {
  final bool? success;
  final String? message;
  final List<WorkingPeriodData>? data;

  WorkingPeriodsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory WorkingPeriodsResponseModel.fromJson(Map<String, dynamic> json) {
    return WorkingPeriodsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => WorkingPeriodData.fromJson(item))
              .toList()
          : null,
    );
  }
}

class WorkingPeriodData {
  final String? vendorId;
  final String? dayOfWeek;
  final String? startTime;
  final String? endTime;
  final String? isClosed;

  WorkingPeriodData({
    this.vendorId,
    this.dayOfWeek,
    this.startTime,
    this.endTime,
    this.isClosed,
  });


  factory WorkingPeriodData.fromJson(Map<String, dynamic> json) {
    return WorkingPeriodData(
      vendorId: json['vendor_id'] as String?,
      dayOfWeek: json['day_of_week'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      isClosed: json['is_closed'] as String?,
    );
  }

  @override
  String toString() {
    return 'VendorOpeningHours(vendorId: $vendorId, dayOfWeek: $dayOfWeek, startTime: $startTime, endTime: $endTime, isClosed: $isClosed)';
  }
}