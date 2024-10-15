class ProductCategoriesModel {
  final bool success;
  final String message;
  final ProductCategoriesData data;

  ProductCategoriesModel({
    required this.success,
    required this.message,
    required this.data,
  });

  // Factory method to create an instance from a JSON map
  factory ProductCategoriesModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoriesModel(
      success: json['success'],
      message: json['message'],
      data: ProductCategoriesData.fromJson(json['data']),
    );
  }
}

class ProductCategoriesData {
  final List<CategoryData> data;

  ProductCategoriesData({
    required this.data,
  });

  // Factory method to create an instance from a JSON map
  factory ProductCategoriesData.fromJson(Map<String, dynamic> json) {
    return ProductCategoriesData(
      data: List<CategoryData>.from(
          json['data'].map((item) => CategoryData.fromJson(item))),
    );
  }
}

class CategoryData {
  final int id;
  final String uuid;
  final int? vendorId;
  final String categoryName;
  final String categoryDescription;
  final dynamic discount;
  final bool isActive;

  CategoryData({
    required this.id,
    required this.uuid,
    this.vendorId,
    required this.categoryName,
    required this.categoryDescription,
    this.discount,
    required this.isActive,
  });

  // Factory method to create an instance from a JSON map
  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return CategoryData(
      id: json['id'],
      uuid: json['uuid'],
      vendorId: json['vendor_id'],
      categoryName: json['category_name'],
      categoryDescription: json['category_description'],
      discount: json['discount'],
      isActive: json['is_active'],
    );
  }
}