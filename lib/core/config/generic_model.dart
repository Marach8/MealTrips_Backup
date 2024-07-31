class GenericResponseModel {
  GenericResponseModel({this.success, this.message});
  bool? success;
  String? message;

  GenericResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }
}