class TopMealsResponseModel {
  final bool? success;
  final String? message;
  final MealsData? data;

  TopMealsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory TopMealsResponseModel.fromJson(Map<String, dynamic> json) {
    return TopMealsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? MealsData.fromJson(json['data']) : null,
    );
  }
}

class MealsData {
  final List<TopMeal>? meals;

  MealsData({this.meals});

  factory MealsData.fromJson(Map<String, dynamic> json) {
    return MealsData(
      meals: json['data'] != null
          ? (json['data'] as List).map((meal) => TopMeal.fromJson(meal)).toList()
          : null,
    );
  }
}

class TopMeal {
  final String? id;
  final String? name;
  final String? description;
  final int? price;
  final List<String>? images;
  final String? type;
  final TopMealCategory? category;
  final String? isActive;
  final Vendor? vendor;
  final int? rating;
  final String? prepTime;
  final List<dynamic>? toppings;

  TopMeal({
    this.id,
    this.name,
    this.description,
    this.price,
    this.images,
    this.type,
    this.category,
    this.isActive,
    this.vendor,
    this.rating,
    this.prepTime,
    this.toppings,
  });

  factory TopMeal.fromJson(Map<String, dynamic> json) {
    return TopMeal(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      price: json['price'] as int?,
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      type: json['type'] as String?,
      category: json['category'] != null
          ? TopMealCategory.fromJson(json['category'])
          : null,
      isActive: json['is_active'] as String?,
      vendor: json['vendor'] != null ? Vendor.fromJson(json['vendor']) : null,
      rating: json['rating'] as int?,
      prepTime: json['prep_time'] as String?,
      toppings: json['toppings'] != null
          ? List<dynamic>.from(json['toppings'])
          : null,
    );
  }
}

class TopMealCategory {
  final int? id;
  final String? name;

  TopMealCategory({this.id, this.name});

  factory TopMealCategory.fromJson(Map<String, dynamic> json) {
    return TopMealCategory(
      id: json['id'] as int?,
      name: json['name'] as String?,
    );
  }
}

class Vendor {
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
  final dynamic rating;

  Vendor({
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

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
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
      rating: json['rating'],
    );
  }
}