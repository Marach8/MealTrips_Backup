import 'package:mealtrips_vendor_v2/global_export.dart';

class AllOrdersResponseModel {
  final bool? status;
  final String? message;
  final List<Order>? data;
  final Links? links;
  final Meta? meta;

  AllOrdersResponseModel({this.status, this.message, this.data, this.links, this.meta});

  factory AllOrdersResponseModel.fromJson(Map<String, dynamic> json) {
    return AllOrdersResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => Order.fromJson(item as Map<String, dynamic>))
          .toList(),
      links: json['links'] != null ? Links.fromJson(json['links']) : null,
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
    );
  }
}

class Order {
  final String? id;
  final int? deliveryFee;
  final int? total;
  final String? status;
  final String? paymentMethod;
  final String? orderNumber;
  final int? mealCount;
  final User? user;
  final String? vendor;
  final List<Item>? items;
  final DeliveryInfo? deliveryInfo;
  final DateTime? orderDate;
  final String? logisticsPartner;
  final String? riderName;
  final String? riderPhone;
  final DateTime? acceptedAt;
  final DateTime? preparedAt;
  final DateTime? dispatchedAt;
  final DateTime? rejectedAt;
  final DateTime? enroutePickupAt;
  final DateTime? cancelledAt;
  final DateTime? arrivedAt;
  final DateTime? riderAssignedAt;
  final double? distance;
  final String? estimatedDuration;
  final DateTime? completedAt;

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
    this.orderDate,
    this.logisticsPartner,
    this.riderName,
    this.riderPhone,
    this.acceptedAt,
    this.preparedAt,
    this.dispatchedAt,
    this.rejectedAt,
    this.enroutePickupAt,
    this.cancelledAt,
    this.arrivedAt,
    this.riderAssignedAt,
    this.distance,
    this.estimatedDuration,
    this.completedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String?,
      deliveryFee: json['delivery_fee'] as int?,
      total: json['total'] as int?,
      status: json['status'] as String?,
      paymentMethod: json['payment_method'] as String?,
      orderNumber: json['order_number'] as String?,
      mealCount: json['meal_count'] as int?,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      vendor: json['vendor'] as String?,
      items: (json['items'] as List<dynamic>?)
          ?.map((item) => Item.fromJson(item as Map<String, dynamic>))
          .toList(),
      deliveryInfo: json['delivery_info'] != null
          ? DeliveryInfo.fromJson(json['delivery_info'])
          : null,
      orderDate: json['order_date'] != null
          ? DateTime.parse(json['order_date'])
          : null,
      logisticsPartner: json['logistics_partner'] as String?,
      riderName: json['rider_name'] as String?,
      riderPhone: json['rider_phone'] as String?,
      acceptedAt: json['accepted_at'] != null
          ? DateTime.parse(json['accepted_at'])
          : null,
      preparedAt: json['prepared_at'] != null
          ? DateTime.parse(json['prepared_at'])
          : null,
      dispatchedAt: json['dispatched_at'] != null
          ? DateTime.parse(json['dispatched_at'])
          : null,
      rejectedAt: json['rejected_at'] != null
          ? DateTime.parse(json['rejected_at'])
          : null,
      enroutePickupAt: json['enroute_pickup_at'] != null
          ? DateTime.parse(json['enroute_pickup_at'])
          : null,
      cancelledAt: json['cancelled_at'] != null
          ? DateTime.parse(json['cancelled_at'])
          : null,
      arrivedAt: json['arrived_at'] != null
          ? DateTime.parse(json['arrived_at'])
          : null,
      riderAssignedAt: json['rider_assigned_at'] != null
          ? DateTime.parse(json['rider_assigned_at'])
          : null,
      distance: json['distance'],
      estimatedDuration: json['estimated_duration'] as String?,
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'])
          : null,
    );
  }
}

class OrderUser {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;

  OrderUser({this.id, this.email, this.firstname, this.lastname, this.fullname});

  factory OrderUser.fromJson(Map<String, dynamic> json) {
    return OrderUser(
      id: json['id'] as int?,
      email: json['email'] as String?,
      firstname: json['firstname'] as String?,
      lastname: json['lastname'] as String?,
      fullname: json['fullname'] as String?,
    );
  }
}

class Item {
  final String? id;
  final Meal? meal;
  final Product? product;
  final int? itemsCount;
  final int? total;
  final String? date;

  Item({this.id, this.meal, this.product, this.itemsCount, this.total, this.date});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'] as String?,
      meal: json['meal'] != null ? Meal.fromJson(json['meal']) : null,
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
      itemsCount: json['items_count'] as int?,
      total: json['total'] as int?,
      date: json['date'],
    );
  }
}

class Meal {
  final String? id;
  final String? name;
  final String? description;
  final int? price;
  final List<String>? images;
  final String? type;
  final int? categoryId;
  final int? vendorId, isActive;

  Meal({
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

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      price: json['price'] as int?,
      images: (json['images'] as List<dynamic>?)?.cast<String>(),
      type: json['type'] as String?,
      categoryId: json['category_id'] as int?,
      vendorId: json['vendor_id'] as int?,
      isActive: json['is_active']
    );
  }
}

class Product {
  final String? id;
  final String? name;
  final String? description;
  final int? price;
  final List<String>? images;
  final String? type;
  final int? categoryId,
  vendorId, isActive;

  Product({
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

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      price: json['price'] as int?,
      images: (json['images'] as List<dynamic>?)?.cast<String>(),
      type: json['type'] as String?,
      categoryId: json['category_id'] as int?,
      vendorId: json['vendor_id'],
      isActive: json['is_active'],
    );
  }
}

class DeliveryInfo {
  final int? id;
  final String? name;
  final String? address;
  final String? phone;
  final dynamic longitude,
  latitude;

  DeliveryInfo({
    this.id,
    this.name,
    this.address,
    this.phone,
    this.longitude,
    this.latitude,
  });

  factory DeliveryInfo.fromJson(Map<String, dynamic> json) {
    return DeliveryInfo(
      id: json['id'] as int?,
      name: json['name'] as String?,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      longitude: json['longitude'],
      latitude: json['latitude']
    );
  }
}

