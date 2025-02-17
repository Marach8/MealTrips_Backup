import 'package:mealtrips_vendor_v2/features/features_exports.dart';

class ProductsResponseModel {
  final bool? success;
  final String? message;
  final ProductDataModel? data;

  ProductsResponseModel({this.success, this.message, this.data});

  factory ProductsResponseModel.fromJson(Map<String, dynamic> json) {
    return ProductsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? ProductDataModel.fromJson(json['data']) : null,
    );
  }
}

class ProductDataModel {
  List<ProductModel>? data;
  final ProductLinksModel? links;
  final ProductMetaModel? meta;

  ProductDataModel({this.data, this.links, this.meta});

  factory ProductDataModel.fromJson(Map<String, dynamic> json) {
    return ProductDataModel(
      data: json['data'] != null
          ? List<ProductModel>.from(
              json['data'].map((item) => ProductModel.fromJson(item)),
            )
          : null,
      links: json['links'] != null ? ProductLinksModel.fromJson(json['links']) : null,
      meta: json['meta'] != null ? ProductMetaModel.fromJson(json['meta']) : null,
    );
  }
}

class ProductModel {
  final String? id;
  final String? name;
  final String? description;
  final int? price;
  final List<String>? images;
  final String? type;
  final CategoryData? category;
  int? isActive;
  final VendorModel? vendor;
  final double? rating;
  final String? vendorType;
  final int? prepTime;
  final List<dynamic>? toppings;
    final List<ComboItem>? comboItems;

  ProductModel({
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
    this.vendorType,
    this.prepTime,
    this.toppings,
    this.comboItems,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      type: json['type'],
      category: json['category'] != null ? CategoryData.fromJson(json['category']) : null,
      isActive: json['is_active'],
      vendor: json['vendor'] != null ? VendorModel.fromJson(json['vendor']) : null,
      rating: json['rating']?.toDouble(),
      vendorType: json['vendor_type'],
      prepTime: json['prep_time'],
      toppings: json['toppings'] != null ? List<dynamic>.from(json['toppings']) : null,
        comboItems: json["combo_items"] == null ? [] : List<ComboItem>.from(json["combo_items"]!.map((x) => ComboItem.fromJson(x))),
    );
  }
}

class ComboItem {
    final int? id;
    final String? name;
    final int? price;
    final int? isRequired;

    ComboItem({
        this.id,
        this.name,
        this.price,
        this.isRequired,
    });

    factory ComboItem.fromJson(Map<String, dynamic> json) => ComboItem(
        id: json["id"],
        name: json["name"],
        price: json["price"],
        isRequired: json["is_required"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "is_required": isRequired,
    };
}

class VendorModel {
  final int? id;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? fullname;
  final String? businessName;
  final int? prepTime;
  final String? longitude, latitude;
  final String? address;
  final dynamic rating;

  VendorModel({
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

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: json['id'],
      email: json['email'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      fullname: json['fullname'],
      businessName: json['business_name'],
      prepTime: json['prep_time'],
      longitude: json['longitude'],
      latitude: json['latitude'],
      address: json['address'],
      rating: json['rating'],
    );
  }
}

class ProductLinksModel {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  ProductLinksModel({this.first, this.last, this.prev, this.next});

  factory ProductLinksModel.fromJson(Map<String, dynamic> json) {
    return ProductLinksModel(
      first: json['first'],
      last: json['last'],
      prev: json['prev'],
      next: json['next'],
    );
  }
}

class ProductMetaModel {
  final int? currentPage;
  final int? from;
  final int? lastPage;
  final List<ProductPageLinkModel>? links;
  final String? path;
  final int? perPage;
  final int? to;
  final int? total;

  ProductMetaModel({
    this.currentPage,
    this.from,
    this.lastPage,
    this.links,
    this.path,
    this.perPage,
    this.to,
    this.total,
  });

  factory ProductMetaModel.fromJson(Map<String, dynamic> json) {
    return ProductMetaModel(
      currentPage: json['current_page'],
      from: json['from'],
      lastPage: json['last_page'],
      links: json['links'] != null
          ? List<ProductPageLinkModel>.from(
              json['links'].map((item) => ProductPageLinkModel.fromJson(item)),
            )
          : null,
      path: json['path'],
      perPage: json['per_page'],
      to: json['to'],
      total: json['total'],
    );
  }
}

class ProductPageLinkModel {
  final String? url;
  final String? label;
  final bool? active;

  ProductPageLinkModel({this.url, this.label, this.active});

  factory ProductPageLinkModel.fromJson(Map<String, dynamic> json) {
    return ProductPageLinkModel(
      url: json['url'],
      label: json['label'],
      active: json['active'],
    );
  }
}