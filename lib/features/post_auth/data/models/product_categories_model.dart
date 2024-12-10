// class ProductCategoriesModel {
//   final bool success;
//   final String message;
//   final ProductCategoriesData data;

//   ProductCategoriesModel({
//     required this.success,
//     required this.message,
//     required this.data,
//   });

//   // Factory method to create an instance from a JSON map
//   factory ProductCategoriesModel.fromJson(Map<String, dynamic> json) {
//     return ProductCategoriesModel(
//       success: json['success'],
//       message: json['message'],
//       data: ProductCategoriesData.fromJson(json['data']),
//     );
//   }
// }

// class ProductCategoriesData {
//   final List<CategoryData> data;

//   ProductCategoriesData({
//     required this.data,
//   });

//   // Factory method to create an instance from a JSON map
//   factory ProductCategoriesData.fromJson(Map<String, dynamic> json) {
//     return ProductCategoriesData(
//       data: List<CategoryData>.from(
//           json['data'].map((item) => CategoryData.fromJson(item))),
//     );
//   }
// }

// class CategoryData {
//   final int? id;
//   final String? uuid;
//   final int? vendorId;
//   final String? categoryName;
//   final String? categoryDescription;
//   final dynamic discount;
//   final bool? isActive;

//   CategoryData({
//     this.id,
//     this.uuid,
//     this.vendorId,
//     this.categoryName,
//     this.categoryDescription,
//     this.discount,
//     this.isActive,
//   });

//   // Factory method to create an instance from a JSON map
//   factory CategoryData.fromJson(Map<String, dynamic> json) {
//     return CategoryData(
//       id: json['id'],
//       uuid: json['uuid'],
//       vendorId: json['vendor_id'],
//       categoryName: json['category_name'],
//       categoryDescription: json['category_description'],
//       discount: json['discount'],
//       isActive: json['is_active'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       // 'id': id,
//       // 'uuid': uuid,
//       // 'vendor_id': vendorId,
//       'name': categoryName,
//       'description': categoryDescription,
//       'discount': discount,
//       'is_active': isActive
//     };
//   }

// }




class ProductCategoriesModel {
  final bool? success;
  final String? message;
  final ProductCategoriesData? data;

  ProductCategoriesModel({this.success, this.message, this.data});

  factory ProductCategoriesModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoriesModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? ProductCategoriesData.fromJson(json['data'])
          : null,
    );
  }
}

class ProductCategoriesData {
  final List<CategoryData>? data;

  ProductCategoriesData({this.data});

  factory ProductCategoriesData.fromJson(Map<String, dynamic> json) {
    return ProductCategoriesData(
      data: (json['data'] as List?)
          ?.map((item) => CategoryData.fromJson(item))
          .toList(),
    );
  }
}

class CategoryData {
  final num? id;
  final String? uuid;
  final dynamic vendorId;
  final String? categoryName;
  final String? categoryDescription;
  final num? discount;
  bool? isActive;

  CategoryData({
    this.id,
    this.uuid,
    this.vendorId,
    this.categoryName,
    this.categoryDescription,
    this.discount,
    this.isActive,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return CategoryData(
      id: json['id'],
      uuid: json['uuid'],
      vendorId: json['vendor_id'] is Map<String, dynamic>
          ? Vendor.fromJson(json['vendor_id'])
          : json['vendor_id'],
      categoryName: json['category_name'],
      categoryDescription: json['category_description'],
      discount: json['discount'],
      isActive: json['is_active'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': categoryName,
      'description': categoryDescription,
      'discount': discount,
      'is_active': isActive,
    };
  }
}

class Vendor {
  final num? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;
  final String? businessName;
  final num? prepTime;
  final num? isClosed;
  final String? openingTime;
  final String? closingTime;
  final num? longitude;
  final num? latitude;
  final String? address;
  final num? rating;

  Vendor({
    this.id,
    this.email,
    this.firstname,
    this.lastname,
    this.fullname,
    this.businessName,
    this.prepTime,
    this.isClosed,
    this.openingTime,
    this.closingTime,
    this.longitude,
    this.latitude,
    this.address,
    this.rating,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      id: json['id'],
      email: json['email'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      fullname: json['fullname'],
      businessName: json['business_name'],
      prepTime: json['prep_time'],
      isClosed: json['is_closed'],
      openingTime: json['opening_time'],
      closingTime: json['closing_time'],
      longitude: json['longitude'],
      latitude: json['latitude'],
      address: json['address'],
      rating: json['rating'],
    );
  }
}
