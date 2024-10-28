class GetEarningsResponseModel {
  final bool? success;
  final String? message;
  final EarningsData? data;

  GetEarningsResponseModel({this.success, this.message, this.data});

  factory GetEarningsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetEarningsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? EarningsData.fromJson(json['data']) : null,
    );
  }
}

class EarningsData {
  final DataOfProgram? program;
  final int? myReferrals;
  final String? message;

  EarningsData({this.program, this.myReferrals, this.message});

  factory EarningsData.fromJson(Map<String, dynamic> json) {
    return EarningsData(
      program: json['program'] != null ? DataOfProgram.fromJson(json['program']) : null,
      myReferrals: json['my_referrals'] as int?,
      message: json['message'] as String?,
    );
  }
}

class DataOfProgram {
  final String? id;
  final String? name;
  final int? criteria;
  final String? endDate;

  DataOfProgram({this.id, this.name, this.criteria, this.endDate});

  factory DataOfProgram.fromJson(Map<String, dynamic> json) {
    return DataOfProgram(
      id: json['id'] as String?,
      name: json['name'] as String?,
      criteria: json['criteria'] as int?,
      endDate: json['end_date'] as String?,
    );
  }
}