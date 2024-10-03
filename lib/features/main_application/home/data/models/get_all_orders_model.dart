class AllOrdersResponseModel {
  final bool? status;
  final String? message;
  final List<Order>? data;

  AllOrdersResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory AllOrdersResponseModel.fromJson(Map<String, dynamic> json) {
    return AllOrdersResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? (json['data'] as List).map((order) => Order.fromJson(order)).toList()
          : null,
    );
  }
}

class Order {
  final String? id;
  final String? deliveryFee;
  final String? total;
  final String? status;
  final String? paymentMethod;
  final String? orderNumber;
  final String? mealCount;
  final Customer? user;
  final String? vendor;
  final List<OrderItem>? items;
  final DeliveryInfo? deliveryInfo;

  Order({
    this.id,
    this.deliveryFee,
    this.total,
    this.status,
    this.paymentMethod,
    this.orderNumber,
    this.mealCount,
    this.user,
    this.vendor,
    this.items,
    this.deliveryInfo,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String?,
      deliveryFee: json['delivery_fee'] as String?,
      total: json['total'] as String?,
      status: json['status'] as String?,
      paymentMethod: json['payment_method'] as String?,
      orderNumber: json['order_number'] as String?,
      mealCount: json['meal_count'] as String?,
      user: json['user'] != null ? Customer.fromJson(json['user']) : null,
      vendor: json['vendor'] as String?,
      items: json['items'] != null
          ? (json['items'] as List).map((item) => OrderItem.fromJson(item)).toList()
          : null,
      deliveryInfo: json['delivery_info'] != null
          ? DeliveryInfo.fromJson(json['delivery_info'])
          : null,
    );
  }
}

class Customer {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;

  Customer({
    this.id,
    this.email,
    this.firstname,
    this.lastname,
    this.fullname,
  });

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

class OrderItem {
  final String? id;
  final Meal? meal;
  final Product? product;
  final String? itemsCount;
  final String? total;
  final String? date;

  OrderItem({
    this.id,
    this.meal,
    this.product,
    this.itemsCount,
    this.total,
    this.date,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] as String?,
      meal: json['meal'] != null ? Meal.fromJson(json['meal']) : null,
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
      itemsCount: json['items_count'] as String?,
      total: json['total'] as String?,
      date: json['date'] as String?,
    );
  }
}

class Meal {
  const Meal();
  factory Meal.fromJson(Map<String, dynamic> json)
    => const Meal();
  // Assuming Meal properties exist, otherwise can be omitted or filled as required
}

class Product {
  final int? id;
  final String? uuid;
  final String? name;
  final String? type;
  final String? productType;
  final String? description;
  final String? categoryId;
  final String? subCategoryId;
  final int? price;
  final String? vendorId;
  final String? isActive;
  final List<String>? images;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final int? rating;

  Product({
    this.id,
    this.uuid,
    this.name,
    this.type,
    this.productType,
    this.description,
    this.categoryId,
    this.subCategoryId,
    this.price,
    this.vendorId,
    this.isActive,
    this.images,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int?,
      uuid: json['uuid'] as String?,
      name: json['name'] as String?,
      type: json['type'] as String?,
      productType: json['product_type'] as String?,
      description: json['description'] as String?,
      categoryId: json['category_id'] as String?,
      subCategoryId: json['sub_category_id'] as String?,
      price: json['price'] as int?,
      vendorId: json['vendor_id'] as String?,
      isActive: json['is_active'] as String?,
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      deletedAt: json['deleted_at'] as String?,
      rating: json['rating'] as int?,
    );
  }
}

class DeliveryInfo {
  final int? id;
  final String? name;

  DeliveryInfo({
    this.id,
    this.name,
  });

  factory DeliveryInfo.fromJson(Map<String, dynamic> json) {
    return DeliveryInfo(
      id: json['id'] as int?,
      name: json['name'] as String?,
    );
  }
}