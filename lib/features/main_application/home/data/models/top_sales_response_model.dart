class TopSalesResponseModel {
  final bool? success;
  final String? message;
  final List<SalesData>? data;

  TopSalesResponseModel({this.success, this.message, this.data});

  factory TopSalesResponseModel.fromJson(Map<String, dynamic> json) {
    return TopSalesResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SalesData.fromJson(e))
          .toList(),
    );
  }
}

class SalesData {
  final TopProduct? product;
  final String? totalSales;
  final String? lastOrdered;

  SalesData({this.product, this.totalSales, this.lastOrdered});

  factory SalesData.fromJson(Map<String, dynamic> json) {
    return SalesData(
      product: json['product'] != null
          ? TopProduct.fromJson(json['product'])
          : null,
      totalSales: json['total_sales'] as String?,
      lastOrdered: json['last_ordered'] as String?,
    );
  }
}

class TopProduct {
  final String? id;
  final String? name;
  final String? description;
  final int? price;
  final List<String>? images;
  final String? type;
  final int? categoryId;
  final int? vendorId;
  final int? isActive;

  TopProduct({
    this.id,
    this.name,
    this.description,
    this.price,
    this.images,
    this.type,
    this.categoryId,
    this.vendorId,
    this.isActive,
  });

  factory TopProduct.fromJson(Map<String, dynamic> json) {
    return TopProduct(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      price: json['price'] as int?,
      images: (json['images'] as List<dynamic>?)?.cast<String>(),
      type: json['type'] as String?,
      categoryId: json['category_id'] as int?,
      vendorId: json['vendor_id'] as int?,
      isActive: json['is_active'] as int?,
    );
  }
}
