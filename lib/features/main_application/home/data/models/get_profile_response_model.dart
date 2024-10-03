class VendorProfileResponseModel {
  final bool? success;
  final String? message;
  final FullProfileData? data;

  VendorProfileResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory VendorProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? FullProfileData.fromJson(json['data']) : null,
    );
  }
}

class FullProfileData {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;
  final bool? emailVerificationStatus;
  final String? role;
  final String? dob;
  final dynamic gender;
  final dynamic phone;
  final String? photo;
  final dynamic longitude;
  final dynamic latitude;
  final String? address;
  final String? isOnline;
  final StateInfo? state;
  final Lga? lga;
  final Bank? bank;
  final int? mealsCount;
  final int? ordersCompleted;
  final BusinessProfileData? profile;

  FullProfileData({
    this.id,
    this.email,
    this.firstname,
    this.lastname,
    this.fullname,
    this.emailVerificationStatus,
    this.role,
    this.dob,
    this.gender,
    this.phone,
    this.photo,
    this.longitude,
    this.latitude,
    this.address,
    this.isOnline,
    this.state,
    this.lga,
    this.bank,
    this.mealsCount,
    this.ordersCompleted,
    this.profile,
  });

  factory FullProfileData.fromJson(Map<String, dynamic> json) {
    return FullProfileData(
      id: json['id'] as int?,
      email: json['email'] as String?,
      firstname: json['firstname'] as String?,
      lastname: json['lastname'] as String?,
      fullname: json['fullname'] as String?,
      emailVerificationStatus: json['email_verification_status'] as bool?,
      role: json['role'] as String?,
      dob: json['dob'] as String?,
      gender: json['gender'] as String?,
      phone: json['phone'] as String?,
      photo: json['photo'] as String?,
      longitude: json['longitude'],
      latitude: json['latitude'],
      address: json['address'] as String?,
      isOnline: json['is_online'] as String?,
      state: json['state'] != null ? StateInfo.fromJson(json['state']) : null,
      lga: json['lga'] != null ? Lga.fromJson(json['lga']) : null,
      bank: json['bank'] != null ? Bank.fromJson(json['bank']) : null,
      mealsCount: json['meals_count'] as int?,
      ordersCompleted: json['orders_completed'] as int?,
      profile: json['profile'] != null ? BusinessProfileData.fromJson(json['profile']) : null,
    );
  }
}

class StateInfo {
  final int? id;
  final String? name;

  StateInfo({this.id, this.name});

  factory StateInfo.fromJson(Map<String, dynamic> json) {
    return StateInfo(
      id: json['id'] as int?,
      name: json['name'] as String?,
    );
  }
}

class Lga {
  final int? id;
  final String? name;

  Lga({this.id, this.name});

  factory Lga.fromJson(Map<String, dynamic> json) {
    return Lga(
      id: json['id'] as int?,
      name: json['name'] as String?,
    );
  }
}

class Bank {
  final String? bankName;
  final String? accountName;
  final String? accountNumber;

  Bank({
    this.bankName,
    this.accountName,
    this.accountNumber,
  });

  factory Bank.fromJson(Map<String, dynamic> json) {
    return Bank(
      bankName: json['bank_name'] as String?,
      accountName: json['account_name'] as String?,
      accountNumber: json['account_number'] as String?,
    );
  }
}

class BusinessProfileData {
  final String? userId;
  final String? businessName;
  final String? prepTime;
  final String? type;
  final String? status;
  final String? isApproved;
  final dynamic rating;

  BusinessProfileData({
    this.userId,
    this.businessName,
    this.prepTime,
    this.type,
    this.status,
    this.isApproved,
    this.rating,
  });

  factory BusinessProfileData.fromJson(Map<String, dynamic> json) {
    return BusinessProfileData(
      userId: json['user_id'] as String?,
      businessName: json['business_name'] as String?,
      prepTime: json['prep_time'] as String?,
      type: json['type'] as String?,
      status: json['status'] as String?,
      isApproved: json['is_approved'] as String?,
      rating: json['rating']
    );
  }
}