// class AllOrdersResponseModel {
//   final bool? status;
//   final String? message;
//   final List<Order>? data;
//   final Links? links;
//   final Meta? meta;

//   AllOrdersResponseModel({
//     this.status,
//     this.message,
//     this.data,
//     this.links,
//     this.meta,
//   });

//   factory AllOrdersResponseModel.fromJson(Map<String, dynamic> json) {
//     return AllOrdersResponseModel(
//       status: json['status'] as bool?,
//       message: json['message'] as String?,
//       data: (json['data'] as List?)
//           ?.map((order) => Order.fromJson(order as Map<String, dynamic>))
//           .toList(),
//       links: json['links'] != null ? Links.fromJson(json['links']) : null,
//       meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
//     );
//   }
// }

// class Order {
//   final String? id;
//   final int? deliveryFee;
//   final int? total;
//   final String? status;
//   final String? paymentMethod;
//   final int? mealCount;
//   final User? user;
//   final String? vendor;
//   final List<Item>? items;
//   final DeliveryInfo? deliveryInfo;
//   final String? orderDate;

//   Order({
//     this.id,
//     this.deliveryFee,
//     this.total,
//     this.status,
//     this.paymentMethod,
//     this.mealCount,
//     this.user,
//     this.vendor,
//     this.items,
//     this.deliveryInfo,
//     this.orderDate,
//   });

//   factory Order.fromJson(Map<String, dynamic> json) {
//     return Order(
//       id: json['id'] as String?,
//       deliveryFee: json['delivery_fee'] as int?,
//       total: json['total'] as int?,
//       status: json['status'] as String?,
//       paymentMethod: json['payment_method'] as String?,
//       mealCount: json['meal_count'] as int?,
//       user: json['user'] != null ? User.fromJson(json['user']) : null,
//       vendor: json['vendor'] as String?,
//       items: (json['items'] as List?)
//           ?.map((item) => Item.fromJson(item as Map<String, dynamic>))
//           .toList(),
//       deliveryInfo: json['delivery_info'] != null
//           ? DeliveryInfo.fromJson(json['delivery_info'])
//           : null,
//       orderDate: json['order_date'] as String?,
//     );
//   }
// }

// class User {
//   final int? id;
//   final String? email;
//   final String? firstname;
//   final String? lastname;
//   final String? fullname;

//   User({
//     this.id,
//     this.email,
//     this.firstname,
//     this.lastname,
//     this.fullname,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'] as int?,
//       email: json['email'] as String?,
//       firstname: json['firstname'] as String?,
//       lastname: json['lastname'] as String?,
//       fullname: json['fullname'] as String?,
//     );
//   }
// }

// class Item {
//   final String? id;
//   final Meal? meal;
//   final int? itemsCount;
//   final int? total;
//   final String? date;

//   Item({
//     this.id,
//     this.meal,
//     this.itemsCount,
//     this.total,
//     this.date,
//   });

//   factory Item.fromJson(Map<String, dynamic> json) {
//     return Item(
//       id: json['id'] as String?,
//       meal: json['meal'] != null ? Meal.fromJson(json['meal']) : null,
//       itemsCount: json['items_count'] as int?,
//       total: json['total'] as int?,
//       date: json['date'] as String?,
//     );
//   }
// }

// class Meal {
//   final String? id;
//   final String? name;
//   final String? description;
//   final int? price;
//   final List<String>? images;
//   final String? type;

//   Meal({
//     this.id,
//     this.name,
//     this.description,
//     this.price,
//     this.images,
//     this.type,
//   });

//   factory Meal.fromJson(Map<String, dynamic> json) {
//     return Meal(
//       id: json['id'] as String?,
//       name: json['name'] as String?,
//       description: json['description'] as String?,
//       price: json['price'] as int?,
//       images: (json['images'] as List?)?.map((i) => i as String).toList(),
//       type: json['type'] as String?,
//     );
//   }
// }

// class DeliveryInfo {
//   final int? id;
//   final String? name;
//   final String? address;
//   final String? phone;
//   final String? longitude;
//   final String? latitude;

//   DeliveryInfo({
//     this.id,
//     this.name,
//     this.address,
//     this.phone,
//     this.longitude,
//     this.latitude,
//   });

//   factory DeliveryInfo.fromJson(Map<String, dynamic> json) {
//     return DeliveryInfo(
//       id: json['id'] as int?,
//       name: json['name'] as String?,
//       address: json['address'] as String?,
//       phone: json['phone'] as String?,
//       longitude: json['longitude'] as String?,
//       latitude: json['latitude'] as String?,
//     );
//   }
// }

// class Links {
//   final String? first;
//   final String? last;
//   final String? prev;
//   final String? next;

//   Links({
//     this.first,
//     this.last,
//     this.prev,
//     this.next,
//   });

//   factory Links.fromJson(Map<String, dynamic> json) {
//     return Links(
//       first: json['first'] as String?,
//       last: json['last'] as String?,
//       prev: json['prev'],
//       next: json['next'],
//     );
//   }
// }

// class Meta {
//   final int? currentPage;
//   final int? from;
//   final int? lastPage;
//   final List<PageLink>? links;
//   final String? path;
//   final int? perPage;
//   final int? to;
//   final int? total;

//   Meta({
//     this.currentPage,
//     this.from,
//     this.lastPage,
//     this.links,
//     this.path,
//     this.perPage,
//     this.to,
//     this.total,
//   });

//   factory Meta.fromJson(Map<String, dynamic> json) {
//     return Meta(
//       currentPage: json['current_page'] as int?,
//       from: json['from'] as int?,
//       lastPage: json['last_page'] as int?,
//       links: (json['links'] as List?)
//           ?.map((link) => PageLink.fromJson(link as Map<String, dynamic>))
//           .toList(),
//       path: json['path'] as String?,
//       perPage: json['per_page'] as int?,
//       to: json['to'] as int?,
//       total: json['total'] as int?,
//     );
//   }
// }

// class PageLink {
//   final String? url;
//   final String? label;
//   final bool? active;

//   PageLink({
//     this.url,
//     this.label,
//     this.active,
//   });

//   factory PageLink.fromJson(Map<String, dynamic> json) {
//     return PageLink(
//       url: json['url'] as String?,
//       label: json['label'] as String?,
//       active: json['active'] as bool?,
//     );
//   }
// }






class AllOrdersResponseModel {
  final bool? status;
  final String? message;
  final List<Order>? data;
  final Links? links;

  AllOrdersResponseModel({
    this.status,
    this.message,
    this.data,
    this.links,
  });

  factory AllOrdersResponseModel.fromJson(Map<String, dynamic> json) {
    return AllOrdersResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List?)
          ?.map((order) => Order.fromJson(order as Map<String, dynamic>))
          .toList(),
      links: json['links'] != null ? Links.fromJson(json['links']) : null,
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
  final OrderUser? user;
  final String? vendor;
  final List<Item>? items;
  final DeliveryInfo? deliveryInfo;
  final String? orderDate;
  final String? logisticsPartner;
  final String? riderName;
  final String? riderPhone;
  final String? acceptedAt;
  final String? dispatchedAt;
  final String? rejectedAt;
  final String? enroutePickupAt;
  final String? cancelledAt;
  final String? arrivedAt;
  final String? riderAssignedAt;
  final String? completedAt;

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
    this.dispatchedAt,
    this.rejectedAt,
    this.enroutePickupAt,
    this.cancelledAt,
    this.arrivedAt,
    this.riderAssignedAt,
    this.completedAt,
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
      user: json['user'] != null ? OrderUser.fromJson(json['user']) : null,
      vendor: json['vendor'] as String?,
      items: (json['items'] as List?)
          ?.map((item) => Item.fromJson(item as Map<String, dynamic>))
          .toList(),
      deliveryInfo: json['delivery_info'] != null
          ? DeliveryInfo.fromJson(json['delivery_info'])
          : null,
      orderDate: json['order_date'] as String?,
      logisticsPartner: json['logistics_partner'] as String?,
      riderName: json['rider_name'] as String?,
      riderPhone: json['rider_phone'] as String?,
      acceptedAt: json['accepted_at'] as String?,
      dispatchedAt: json['dispatched_at'] as String?,
      rejectedAt: json['rejected_at'] as String?,
      enroutePickupAt: json['enroute_pickup_at'] as String?,
      cancelledAt: json['cancelled_at'] as String?,
      arrivedAt: json['arrived_at'] as String?,
      riderAssignedAt: json['rider_assigned_at'] as String?,
      completedAt: json['completed_at'] as String?,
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
  final Meal? meal; // Nullable meal field, can be null
  final String? itemsCount;
  final String? total;
  final String? date;

  Item({
    this.id,
    this.meal,
    this.itemsCount,
    this.total,
    this.date,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'] as String?,
      meal: json['meal'] != null ? Meal.fromJson(json['meal']) : null,
      itemsCount: json['items_count'] as String?,
      total: json['total'] as String?,
      date: json['date'] as String?,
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
      id: json['id'] as int?,
      name: json['name'] as String?,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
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

  Meal({
    this.id,
    this.name,
    this.description,
    this.price,
    this.images,
    this.type,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      price: json['price'] as int?,
      images: (json['images'] as List?)?.map((i) => i as String).toList(),
      type: json['type'] as String?,
    );
  }
}

class Links {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  Links({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      first: json['first'] as String?,
      last: json['last'] as String?,
      prev: json['prev'] as String?,
      next: json['next'] as String?,
    );
  }
}