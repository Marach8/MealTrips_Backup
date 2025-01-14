// To parse this JSON data, do
//
//     final singleOrderModel = singleOrderModelFromJson(jsonString);

import 'dart:convert';

SingleOrderModel singleOrderModelFromJson(String str) => SingleOrderModel.fromJson(json.decode(str));

String singleOrderModelToJson(SingleOrderModel data) => json.encode(data.toJson());

class SingleOrderModel {
    final bool? success;
    final String? message;
    final Data? data;

    SingleOrderModel({
        this.success,
        this.message,
        this.data,
    });

    factory SingleOrderModel.fromJson(Map<String, dynamic> json) => SingleOrderModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    final String? id;
    final int? deliveryFee;
    final int? total;
    final String? status;
    final String? paymentMethod;
    final dynamic payforme;
    final String? orderNumber;
    final int? mealCount;
    final User? user;
    final String? vendor;
    final List<Item>? items;
    final DeliveryInfo? deliveryInfo;
    final DateTime? orderDate;
    final String? logisticsPartner;
    final dynamic riderName;
    final dynamic riderPhone;
    final dynamic riderEmail;
    final DateTime? acceptedAt;
    final DateTime? preparedAt;
    final dynamic dispatchedAt;
    final dynamic rejectedAt;
    final dynamic enroutePickupAt;
    final dynamic cancelledAt;
    final dynamic arrivedAt;
    final dynamic riderAssignedAt;
    final double? distance;
    final int? estimatedDuration;
    final dynamic completedAt;

    Data({
        this.id,
        this.deliveryFee,
        this.total,
        this.status,
        this.paymentMethod,
        this.payforme,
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
        this.riderEmail,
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

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        deliveryFee: json["delivery_fee"],
        total: json["total"],
        status: json["status"],
        paymentMethod: json["payment_method"],
        payforme: json["payforme"],
        orderNumber: json["order_number"],
        mealCount: json["meal_count"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        vendor: json["vendor"],
        items: json["items"] == null ? [] : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
        deliveryInfo: json["delivery_info"] == null ? null : DeliveryInfo.fromJson(json["delivery_info"]),
        orderDate: json["order_date"] == null ? null : DateTime.parse(json["order_date"]),
        logisticsPartner: json["logistics_partner"],
        riderName: json["rider_name"],
        riderPhone: json["rider_phone"],
        riderEmail: json["rider_email"],
        acceptedAt: json["accepted_at"] == null ? null : DateTime.parse(json["accepted_at"]),
        preparedAt: json["prepared_at"] == null ? null : DateTime.parse(json["prepared_at"]),
        dispatchedAt: json["dispatched_at"],
        rejectedAt: json["rejected_at"],
        enroutePickupAt: json["enroute_pickup_at"],
        cancelledAt: json["cancelled_at"],
        arrivedAt: json["arrived_at"],
        riderAssignedAt: json["rider_assigned_at"],
        distance: json["distance"]?.toDouble(),
        estimatedDuration: json["estimated_duration"],
        completedAt: json["completed_at"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "delivery_fee": deliveryFee,
        "total": total,
        "status": status,
        "payment_method": paymentMethod,
        "payforme": payforme,
        "order_number": orderNumber,
        "meal_count": mealCount,
        "user": user?.toJson(),
        "vendor": vendor,
        "items": items == null ? [] : List<dynamic>.from(items!.map((x) => x.toJson())),
        "delivery_info": deliveryInfo?.toJson(),
        "order_date": orderDate?.toIso8601String(),
        "logistics_partner": logisticsPartner,
        "rider_name": riderName,
        "rider_phone": riderPhone,
        "rider_email": riderEmail,
        "accepted_at": acceptedAt?.toIso8601String(),
        "prepared_at": preparedAt?.toIso8601String(),
        "dispatched_at": dispatchedAt,
        "rejected_at": rejectedAt,
        "enroute_pickup_at": enroutePickupAt,
        "cancelled_at": cancelledAt,
        "arrived_at": arrivedAt,
        "rider_assigned_at": riderAssignedAt,
        "distance": distance,
        "estimated_duration": estimatedDuration,
        "completed_at": completedAt,
    };
}

class DeliveryInfo {
    final int? id;
    final String? name;
    final String? address;
    final dynamic email;
    final String? phone;
    final String? longitude;
    final String? latitude;

    DeliveryInfo({
        this.id,
        this.name,
        this.address,
        this.email,
        this.phone,
        this.longitude,
        this.latitude,
    });

    factory DeliveryInfo.fromJson(Map<String, dynamic> json) => DeliveryInfo(
        id: json["id"],
        name: json["name"],
        address: json["address"],
        email: json["email"],
        phone: json["phone"],
        longitude: json["longitude"],
        latitude: json["latitude"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "address": address,
        "email": email,
        "phone": phone,
        "longitude": longitude,
        "latitude": latitude,
    };
}

class Item {
    final String? id;
    final Product? product;
    final int? itemsCount;
    final int? total;
    final String? itemType;
    final DateTime? date;

    Item({
        this.id,
        this.product,
        this.itemsCount,
        this.total,
        this.itemType,
        this.date,
    });

    factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json["id"],
        product: json["product"] == null ? null : Product.fromJson(json["product"]),
        itemsCount: json["items_count"],
        total: json["total"],
        itemType: json["item_type"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "product": product?.toJson(),
        "items_count": itemsCount,
        "total": total,
        "item_type": itemType,
        "date": date?.toIso8601String(),
    };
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

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        price: json["price"],
        images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
        type: json["type"],
        categoryId: json["category_id"],
        vendorId: json["vendor_id"],
        isActive: json["is_active"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "price": price,
        "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
        "type": type,
        "category_id": categoryId,
        "vendor_id": vendorId,
        "is_active": isActive,
    };
}

class User {
    final int? id;
    final String? email;
    final String? firstname;
    final String? lastname;
    final String? fullname;

    User({
        this.id,
        this.email,
        this.firstname,
        this.lastname,
        this.fullname,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        email: json["email"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        fullname: json["fullname"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "firstname": firstname,
        "lastname": lastname,
        "fullname": fullname,
    };
}
