class ToppingsResponseModel {
  final bool? success;
  final String? message;
  final ToppingDataModel? data;

  ToppingsResponseModel({this.success, this.message, this.data});

  factory ToppingsResponseModel.fromJson(Map<String, dynamic> json) {
    return ToppingsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? ToppingDataModel.fromJson(json['data']) : null,
    );
  }
}

class ToppingDataModel {
  final List<ToppingModel>? toppings;
  final LinksModel? links;
  final MetaModel? meta;

  ToppingDataModel({this.toppings, this.links, this.meta});

  factory ToppingDataModel.fromJson(Map<String, dynamic> json) {
    return ToppingDataModel(
      toppings: json['data'] != null
          ? List<ToppingModel>.from(
              json['data'].map((item) => ToppingModel.fromJson(item)),
            )
          : null,
      links: json['links'] != null ? LinksModel.fromJson(json['links']) : null,
      meta: json['meta'] != null ? MetaModel.fromJson(json['meta']) : null,
    );
  }
}

class ToppingModel {
  final String? id;
  final String? name;
  final String? description;
  final int? price, isFree;
  final List<dynamic>? images;
  int? isActive;
  final DateTime? createdAt, updatedAt;

  ToppingModel({
    this.id,
    this.name,
    this.description,
    this.price,
    this.images,
    this.createdAt,
    this.updatedAt,
    this.isActive,
    this.isFree
  });

  factory ToppingModel.fromJson(Map<String, dynamic> json) {
    return ToppingModel(
      id: json['id'],
      isActive: json['is_active'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      images: json['images'],
      isFree: json['is_free'],
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }
}

class LinksModel {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  LinksModel({this.first, this.last, this.prev, this.next});

  factory LinksModel.fromJson(Map<String, dynamic> json) {
    return LinksModel(
      first: json['first'],
      last: json['last'],
      prev: json['prev'],
      next: json['next'],
    );
  }
}

class MetaModel {
  final int? currentPage;
  final int? from;
  final int? lastPage;
  final List<PageLinkModel>? links;
  final String? path;
  final int? perPage;
  final int? to;
  final int? total;

  MetaModel({
    this.currentPage,
    this.from,
    this.lastPage,
    this.links,
    this.path,
    this.perPage,
    this.to,
    this.total,
  });

  factory MetaModel.fromJson(Map<String, dynamic> json) {
    return MetaModel(
      currentPage: json['current_page'],
      from: json['from'],
      lastPage: json['last_page'],
      links: json['links'] != null
          ? List<PageLinkModel>.from(
              json['links'].map((item) => PageLinkModel.fromJson(item)),
            )
          : null,
      path: json['path'],
      perPage: json['per_page'],
      to: json['to'],
      total: json['total'],
    );
  }
}

class PageLinkModel {
  final String? url;
  final String? label;
  final bool? active;

  PageLinkModel({this.url, this.label, this.active});

  factory PageLinkModel.fromJson(Map<String, dynamic> json) {
    return PageLinkModel(
      url: json['url'],
      label: json['label'],
      active: json['active'],
    );
  }
}