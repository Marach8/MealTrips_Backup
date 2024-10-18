// class CreateVoucherResponseModel {
//   final bool? success;
//   final String? message;
//   final VoucherData? data;

//   CreateVoucherResponseModel({
//     this.success,
//     this.message,
//     this.data,
//   });

//   factory CreateVoucherResponseModel.fromJson(Map<String, dynamic> json) {
//     return CreateVoucherResponseModel(
//       success: json['success'] as bool?,
//       message: json['message'] as String?,
//       data: json['data'] != null ? VoucherData.fromJson(json['data']) : null,
//     );
//   }
// }

// class VoucherData {
//   final int? id;
//   final String? uuid;
//   final String? name;
//   final String? description;
//   final String? couponCode;
//   final List<String>? categories;
//   final String? eligibleUsers;
//   final List<String>? usersEmail;
//   final int? isActive;
//   final VoucherCreatorData? creator;
//   final String? couponType;
//   final int? usage;
//   final String? amountType;
//   final int? amount;
//   final String? expiryDate;
//   final String? createdAt;
//   final String? updatedAt;

//   VoucherData({
//     this.id,
//     this.uuid,
//     this.name,
//     this.description,
//     this.couponCode,
//     this.categories,
//     this.eligibleUsers,
//     this.usersEmail,
//     this.isActive,
//     this.creator,
//     this.couponType,
//     this.usage,
//     this.amountType,
//     this.amount,
//     this.expiryDate,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory VoucherData.fromJson(Map<String, dynamic> json) {
//     return VoucherData(
//       id: json['id'] as int?,
//       uuid: json['uuid'] as String?,
//       name: json['name'] as String?,
//       description: json['description'] as String?,
//       couponCode: json['coupon_code'] as String?,
//       categories: (json['categories'] as List<dynamic>?)?.map((e) => e as String).toList(),
//       eligibleUsers: json['eligible_users'] as String?,
//       usersEmail: (json['users_email'] as List<dynamic>?)?.map((e) => e as String).toList(),
//       isActive: json['is_active'] as int?,
//       creator: json['creator'] != null ? VoucherCreatorData.fromJson(json['creator']) : null,
//       couponType: json['coupon_type'] as String?,
//       usage: json['usage'] as int?,
//       amountType: json['amount_type'] as String?,
//       amount: json['amount'] as int?,
//       expiryDate: json['expiry_date'] as String?,
//       createdAt: json['created_at'] as String?,
//       updatedAt: json['updated_at'] as String?,
//     );
//   }
// }

// class VoucherCreatorData {
//   final int? id;
//   final String? email;
//   final String? firstname;
//   final String? lastname;
//   final String? fullname;
//   final String? businessName;
//   final String? prepTime;
//   final String? longitude;
//   final String? latitude;
//   final String? address;
//   final String? rating;

//   VoucherCreatorData({
//     this.id,
//     this.email,
//     this.firstname,
//     this.lastname,
//     this.fullname,
//     this.businessName,
//     this.prepTime,
//     this.longitude,
//     this.latitude,
//     this.address,
//     this.rating,
//   });

//   factory VoucherCreatorData.fromJson(Map<String, dynamic> json) {
//     return VoucherCreatorData(
//       id: json['id'] as int?,
//       email: json['email'] as String?,
//       firstname: json['firstname'] as String?,
//       lastname: json['lastname'] as String?,
//       fullname: json['fullname'] as String?,
//       businessName: json['business_name'] as String?,
//       prepTime: json['prep_time'] as String?,
//       longitude: json['longitude'] as String?,
//       latitude: json['latitude'] as String?,
//       address: json['address'] as String?,
//       rating: json['rating'] as String?,
//     );
//   }
// }





class CreateVoucherResponseModel {
  final bool? success;
  final String? message;
  final VoucherData? data;

  CreateVoucherResponseModel({this.success, this.message, this.data});

  factory CreateVoucherResponseModel.fromJson(Map<String, dynamic> json) {
    return CreateVoucherResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: VoucherData.fromJson(json['data']),
    );
  }
}

class VoucherData {
  final int? id;
  final String? uuid;
  final String? name;
  final String? description;
  final String? couponCode;
  final List<VoucherCat>? categories;
  final String? eligibleUsers;
  final List<String>? usersEmail;
  final int? isActive;
  final VoucherCreatorData? creator;
  final String? couponType;
  final int? usage;
  final String? amountType;
  final double? amount;
  final String? expiryDate;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  VoucherData({
    this.id,
    this.uuid,
    this.name,
    this.description,
    this.couponCode,
    this.categories,
    this.eligibleUsers,
    this.usersEmail,
    this.isActive,
    this.creator,
    this.couponType,
    this.usage,
    this.amountType,
    this.amount,
    this.expiryDate,
    this.createdAt,
    this.updatedAt,
  });

  factory VoucherData.fromJson(Map<String, dynamic> json) {
    return VoucherData(
      id: json['id'] as int?,
      uuid: json['uuid'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      couponCode: json['coupon_code'] as String?,
      categories: (json['categories'] as List?)
          ?.map((category) => VoucherCat.fromJson(category as Map<String, dynamic>))
          .toList(),
      eligibleUsers: json['eligible_users'] as String?,
      usersEmail: (json['users_email'] as List?)?.cast<String>(),
      isActive: json['is_active'] as int?,
      creator: json['creator'] != null ? VoucherCreatorData.fromJson(json['creator'] as Map<String, dynamic>) : null,
      couponType: json['coupon_type'] as String?,
      usage: json['usage'] as int?,
      amountType: json['amount_type'] as String?,
      amount: json['amount']?.toDouble(),
      expiryDate: json['expiry_date'] as String?,
      createdAt: DateTime.tryParse(json['created_at'] as String),
      updatedAt: DateTime.tryParse(json['updated_at'] as String),
    );
  }
}

class VoucherCat {
  final String? name;
  final String? description;

  VoucherCat({this.name, this.description});

  factory VoucherCat.fromJson(Map<String, dynamic> json) {
    return VoucherCat(
      name: json['name'] as String?,
      description: json['description'] as String?
    );
  }
}

class VoucherCreatorData {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;
  final String? businessName;
  final String? prepTime;
  final dynamic longitude;
  final dynamic latitude;
  final String? address;
  final dynamic rating;

  VoucherCreatorData({
    this.id,
    this.email,
    this.firstname,
    this.lastname,
    this.fullname,
    this.businessName,
    this.prepTime,
    this.longitude,
    this.latitude,
    this.address,
    this.rating,
  });

  factory VoucherCreatorData.fromJson(Map<String, dynamic> json) {
    return VoucherCreatorData(
      id: json['id'] as int?,
      email: json['email'] as String?,
      firstname: json['firstname'] as String?,
      lastname: json['lastname'] as String?,
      fullname: json['fullname'] as String?,
      businessName: json['business_name'] as String?,
      prepTime: json['prep_time'] as String?,
      longitude: json['longitude'],
      latitude: json['latitude'],
      address: json['address'] as String?,
      rating: json['rating'],
    );
  }
}