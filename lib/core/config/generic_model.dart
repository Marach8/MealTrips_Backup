class GenericResponseModel {
  GenericResponseModel({this.isSuccessful, this.responseMessage});
  bool? isSuccessful;
  String? responseMessage;

  GenericResponseModel.fromJson(Map<String, dynamic> json) {
    isSuccessful = json['success'];
    responseMessage = json['message'];
  }
}