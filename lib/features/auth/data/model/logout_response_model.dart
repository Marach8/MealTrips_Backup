class LogoutResponseModel {
  final bool? success;
  final String? message;
  final List<dynamic>? data;

  LogoutResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory LogoutResponseModel.fromJson(Map<String, dynamic> json) {
    return LogoutResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? List<dynamic>.from(json['data']) : null,
    );
  }
}