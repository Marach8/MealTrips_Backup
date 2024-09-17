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
  final List<ProductData> data;

  ProductCategoriesData({
    required this.data,
  });

  // Factory method to create an instance from a JSON map
  factory ProductCategoriesData.fromJson(Map<String, dynamic> json) {
    return ProductCategoriesData(
      data: List<ProductData>.from(
          json['data'].map((item) => ProductData.fromJson(item))),
    );
  }
}

class ProductData {
  final int id;
  final String uuid;
  final int? vendorId;
  final String categoryName;
  final String categoryDescription;
  final dynamic discount;
  final bool isActive;

  ProductData({
    required this.id,
    required this.uuid,
    this.vendorId,
    required this.categoryName,
    required this.categoryDescription,
    this.discount,
    required this.isActive,
  });

  // Factory method to create an instance from a JSON map
  factory ProductData.fromJson(Map<String, dynamic> json) {
    return ProductData(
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