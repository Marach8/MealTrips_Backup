class RequestDispatcherModel {
  String address, orderUid,
  longitude, latitude,
  contactPhoneNumber, contactName;

  RequestDispatcherModel({
    required this.address,
    required this.longitude,
    required this.latitude,
    required this.contactPhoneNumber,
    required this.contactName,
    required this.orderUid
  });

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'longitude': longitude,
      'latitude': latitude,
      'contact_phone_number': contactPhoneNumber,
      'contact_name': contactName,
    };
  }
}