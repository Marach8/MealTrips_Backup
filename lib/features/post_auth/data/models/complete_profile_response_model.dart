class CompleteProfileResponseModel {
  final bool? success;
  final String? message;
  final ProfileData? data;

  CompleteProfileResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory CompleteProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return CompleteProfileResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? ProfileData.fromJson(json['data']) : null,
    );
  }
}

class ProfileData {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;
  final bool? emailVerificationStatus;
  final String? role;
  final String? dob;
  final String? gender;
  final String? phone;
  final String? photo;
  final dynamic longitude;
  final dynamic latitude;
  final String? address;
  final String? isOnline;
  final StateDetails? state;
  final LgaDetails? lga;
  final BankDetails? bank;
  final int? ordersCompleted;
  final List<dynamic>? deliveryAddress;
  final ProfileDetails? profile;

  ProfileData({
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
    this.ordersCompleted,
    this.deliveryAddress,
    this.profile,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      id: json['id'],
      email: json['email'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      fullname: json['fullname'],
      emailVerificationStatus: json['email_verification_status'],
      role: json['role'],
      dob: json['dob'],
      gender: json['gender'],
      phone: json['phone'],
      photo: json['photo'],
      longitude: json['longitude'],
      latitude: json['latitude'],
      address: json['address'],
      isOnline: json['is_online'],
      state: json['state'] != null ? StateDetails.fromJson(json['state']) : null,
      lga: json['lga'] != null ? LgaDetails.fromJson(json['lga']) : null,
      bank: json['bank'] != null ? BankDetails.fromJson(json['bank']) : null,
      ordersCompleted: json['orders_completed'],
      deliveryAddress: json['delivery_address'] != null
        ? List<dynamic>.from(json['delivery_address'])
        : null,
      profile: json['profile'] != null
        ? ProfileDetails.fromJson(json['profile'])
        : null,
    );
  }
}

class StateDetails {
  final int? id;
  final String? name;

  StateDetails({
    this.id,
    this.name,
  });

  factory StateDetails.fromJson(Map<String, dynamic> json) {
    return StateDetails(
      id: json['id'],
      name: json['name'],
    );
  }
}

class LgaDetails {
  final int? id;
  final String? name;

  LgaDetails({
    this.id,
    this.name,
  });

  factory LgaDetails.fromJson(Map<String, dynamic> json) {
    return LgaDetails(
      id: json['id'],
      name: json['name'],
    );
  }
}

class BankDetails {
  final String? bankName;
  final String? accountName;
  final String? accountNumber;

  BankDetails({
    this.bankName,
    this.accountName,
    this.accountNumber,
  });

  factory BankDetails.fromJson(Map<String, dynamic> json) {
    return BankDetails(
      bankName: json['bank_name'],
      accountName: json['account_name'],
      accountNumber: json['account_number'],
    );
  }
}

class ProfileDetails {
  final String? userId;

  ProfileDetails({
    this.userId,
  });

  factory ProfileDetails.fromJson(Map<String, dynamic> json) {
    return ProfileDetails(
      userId: json['user_id'],
    );
  }
}