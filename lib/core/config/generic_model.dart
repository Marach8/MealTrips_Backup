class GenericResponseModel {
  bool? isSuccessful;
  String? responseMessage;
  dynamic data;

  GenericResponseModel({
    this.isSuccessful,
    this.responseMessage,
    this.data
  });

  GenericResponseModel.fromJson(Map<String, dynamic> json) {
    isSuccessful = json['success'];
    responseMessage = json['message'];
    data = json['data'];
  }
}