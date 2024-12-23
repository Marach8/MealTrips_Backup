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
  final int? vendorId, isClosed;
  final String? dayOfWeek;
  final String? startTime;
  final String? endTime;

  WorkingPeriodData({
    this.vendorId,
    this.dayOfWeek,
    this.startTime,
    this.endTime,
    this.isClosed,
  });


  factory WorkingPeriodData.fromJson(Map<String, dynamic> json) {
    return WorkingPeriodData(
      vendorId: json['vendor_id'],
      dayOfWeek: json['day_of_week'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      isClosed: json['is_closed'],
    );
  }

  @override
  String toString() {
    return 'VendorOpeningHours(vendorId: $vendorId, dayOfWeek: $dayOfWeek, startTime: $startTime, endTime: $endTime, isClosed: $isClosed)';
  }
}