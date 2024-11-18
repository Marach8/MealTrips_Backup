import 'package:mealtrips_vendor_v2/global_export.dart';

class AllOrdersResponseModel {
  final bool? status;
  final String? message;
  final List<Order>? data;
  final Links? links;
  final Meta? meta;

  AllOrdersResponseModel({
    this.status,
    this.message,
    this.data,
    this.links,
    this.meta,
  });

  factory AllOrdersResponseModel.fromJson(Map<String, dynamic> json) {
    return AllOrdersResponseModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null
          ? (json['data'] as List).map((i) => Order.fromJson(i)).toList()
          : null,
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
  final String? orderDate;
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
  final int? estimatedDuration;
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
      id: json['id'],
      deliveryFee: json['delivery_fee'],
      total: json['total'],
      status: json['status'],
      paymentMethod: json['payment_method'],
      orderNumber: json['order_number'],
      mealCount: json['meal_count'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      vendor: json['vendor'],
      items: json['items'] != null
          ? (json['items'] as List).map((i) => Item.fromJson(i)).toList()
          : null,
      deliveryInfo: json['delivery_info'] != null
          ? DeliveryInfo.fromJson(json['delivery_info'])
          : null,
      orderDate: json['order_date'],
      logisticsPartner: json['logistics_partner'],
      riderName: json['rider_name'],
      riderPhone: json['rider_phone'],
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
      distance: json['distance']?.toDouble(),
      estimatedDuration: json['estimated_duration'],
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

  OrderUser({
    this.id,
    this.email,
    this.firstname,
    this.lastname,
    this.fullname,
  });

  factory OrderUser.fromJson(Map<String, dynamic> json) {
    return OrderUser(
      id: json['id'],
      email: json['email'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      fullname: json['fullname'],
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

  Item({
    this.id,
    this.meal,
    this.product,
    this.itemsCount,
    this.total,
    this.date,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      meal: json['meal'] != null ? Meal.fromJson(json['meal']) : null,
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
      itemsCount: json['items_count'],
      total: json['total'],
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
  final int? vendorId;
  final int? isActive;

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
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      type: json['type'],
      categoryId: json['category_id'],
      vendorId: json['vendor_id'],
      isActive: json['is_active'],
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
  final int? categoryId;
  final int? vendorId;
  final int? isActive;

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
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      type: json['type'],
      categoryId: json['category_id'],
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
  final String? longitude;
  final String? latitude;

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
      id: json['id'],
      name: json['name'],
      address: json['address'],
      phone: json['phone'],
      longitude: json['longitude'],
      latitude: json['latitude'],
    );
  }
}

class MetaLink {
  final String? url;
  final String? label;
  final bool? active;

  MetaLink({
    this.url,
    this.label,
    this.active,
  });

  factory MetaLink.fromJson(Map<String, dynamic> json) {
    return MetaLink(
      url: json['url'],
      label: json['label'],
      active: json['active'],
    );
  }
}