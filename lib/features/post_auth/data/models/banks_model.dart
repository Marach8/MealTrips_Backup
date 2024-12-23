class BanksModel {
  final bool? success;
  final String? message;
  final List<dynamic>? data;

  BanksModel({
    this.success,
    this.message,
    this.data,
  });

  factory BanksModel.fromJson(Map<String, dynamic> json)
    => BanksModel(
      success: json['success'],
      message: json['message'],
      data: json['data']?.map((bankJson) => BankData.fromJson(bankJson))
          .toList()
    );
  }


class BankData {
  final int? id;
  final String? name,
  abbreviation, code;

  BankData({
    this.id,
    this.name,
    this.abbreviation,
    this.code
  });

  factory BankData.fromJson(Map<String, dynamic> json) {
    return BankData(
      id: json['id'],
      name: json['name'],
      abbreviation: json['abbreviation'],
      code: json['code']
    );
  }
}