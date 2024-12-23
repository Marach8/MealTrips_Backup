class WalletBalanceModel {
  final bool? success;
  final String? message;
  final int? data;

  WalletBalanceModel({
    this.success,
    this.message,
    this.data,
  });

  factory WalletBalanceModel.fromJson(Map<String, dynamic> json) {
    return WalletBalanceModel(
      success: json['success'],
      message: json['message'],
      data: json['data'],
    );
  }
}