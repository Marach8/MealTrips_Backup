class RiderStatusResponseModel {
  final bool? success;
  final String? message;
  final DispatchData? data;

  RiderStatusResponseModel({this.success, this.message, this.data});

  factory RiderStatusResponseModel.fromJson(Map<String, dynamic> json) {
    return RiderStatusResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? DispatchData.fromJson(json['data']) : null,
    );
  }
}

class DispatchData {
  final int? id;
  final String? logisticsOrderId;
  String? status;
  final String? logisticsPartner;
  final String? driverName;
  final String? driverEmail;
  final String? driverPhone;
  final ProductOrder? order;
  final String? driverEta;
  final String? trackingUrl;

  DispatchData({
    this.id,
    this.logisticsOrderId,
    this.status,
    this.logisticsPartner,
    this.driverName,
    this.driverEmail,
    this.driverPhone,
    this.order,
    this.driverEta,
    this.trackingUrl,
  });

  factory DispatchData.fromJson(Map<String, dynamic> json) {
    return DispatchData(
      id: json['id'] as int?,
      logisticsOrderId: json['logistics_order_id'] as String?,
      status: json['status'] as String?,
      logisticsPartner: json['logistics_partner'] as String?,
      driverName: json['driver_name'] as String?,
      driverEmail: json['driver_email'] as String?,
      driverPhone: json['driver_phone'] as String?,
      order: json['order'] != null ? ProductOrder.fromJson(json['order']) : null,
      driverEta: json['driver_eta'] as String?,
      trackingUrl: json['tracking_url'] as String?,
    );
  }
}

class ProductOrder {
  final String? uuid;
  final Customer? user;
  final num? subTotal;
  final num? distance;
  final int? estimatedDuration;

  ProductOrder({this.uuid, this.user, this.subTotal, this.distance, this.estimatedDuration});

  factory ProductOrder.fromJson(Map<String, dynamic> json) {
    return ProductOrder(
      uuid: json['uuid'] as String?,
      user: json['user'] != null ? Customer.fromJson(json['user']) : null,
      subTotal: json['sub_total'] as num?,
      distance: json['distance'] as num?,
      estimatedDuration: json['estimated_duration'] as int?,
    );
  }
}

class Customer {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;

  Customer({this.id, this.email, this.firstname, this.lastname, this.fullname});

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] as int?,
      email: json['email'] as String?,
      firstname: json['firstname'] as String?,
      lastname: json['lastname'] as String?,
      fullname: json['fullname'] as String?,
    );
  }
}
