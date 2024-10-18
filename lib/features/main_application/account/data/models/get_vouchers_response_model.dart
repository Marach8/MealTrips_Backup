class GetVendorVouchersResponseModel {
  final bool? success;
  final String? message;
  final CouponDataContainer? data;

  GetVendorVouchersResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetVendorVouchersResponseModel.fromJson(Map<String, dynamic> json) {
    return GetVendorVouchersResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? CouponDataContainer.fromJson(json['data']) : null,
    );
  }
}

class CouponDataContainer {
  final List<CouponData>? data;

  CouponDataContainer({
    this.data,
  });

  factory CouponDataContainer.fromJson(Map<String, dynamic> json) {
    return CouponDataContainer(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CouponData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CouponData {
  final int? id;
  final String? uuid;
  final String? name;
  final String? description;
  final String? couponCode;
  final List<VoucherCategory>? categories;
  final String? eligibleUsers;
  final List<String>? usersEmail;
  String? isActive;
  final Creator? creator;
  final String? couponType;
  final String? usage;
  final String? amountType;
  final String? amount;
  final String? expiryDate;
  final String? createdAt;
  final String? updatedAt;

  CouponData({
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

  factory CouponData.fromJson(Map<String, dynamic> json) {
    return CouponData(
      id: json['id'] as int?,
      uuid: json['uuid'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      couponCode: json['coupon_code'] as String?,
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => VoucherCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
      eligibleUsers: json['eligible_users'] as String?,
      usersEmail: (json['users_email'] as List<dynamic>?)?.map((e) => e as String).toList(),
      isActive: json['is_active'] as String?,
      creator: json['creator'] != null ? Creator.fromJson(json['creator']) : null,
      couponType: json['coupon_type'] as String?,
      usage: json['usage'] as String?,
      amountType: json['amount_type'] as String?,
      amount: json['amount'] as String?,
      expiryDate: json['expiry_date'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }
}

class VoucherCategory {
  final String? name;
  final String? description;

  VoucherCategory({
    this.name,
    this.description,
  });

  factory VoucherCategory.fromJson(Map<String, dynamic> json) {
    return VoucherCategory(
      name: json['name'] as String?,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
    };
  }
}

class Creator {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;
  final String? businessName;
  final String? prepTime;
  final String? longitude;
  final String? latitude;
  final String? address;
  final String? rating;

  Creator({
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

  factory Creator.fromJson(Map<String, dynamic> json) {
    return Creator(
      id: json['id'] as int?,
      email: json['email'] as String?,
      firstname: json['firstname'] as String?,
      lastname: json['lastname'] as String?,
      fullname: json['fullname'] as String?,
      businessName: json['business_name'] as String?,
      prepTime: json['prep_time'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      address: json['address'] as String?,
      rating: json['rating'] as String?,
    );
  }
}