class AddOrEditToppingRequestModel {
  final String name;
  final String description;
  final int? productId;
  final bool isFree;
  final int price;
  final String? toppingId;
  final List<String> images;

  AddOrEditToppingRequestModel({
    required this.name,
    required this.description,
    this.productId,
    required this.isFree,
    required this.price,
    required this.images,
    this.toppingId
  });

  Map<String, dynamic> toJsonAdd() {
    return {
      'name': name,
      'description': description,
      'product_id': productId,
      'is_free': isFree,
      'price': price,
      'images': images,
    };
  }


  Map<String, dynamic> toJsonEdit() {
    return {
      'name': name,
      'description': description,
      'is_free': isFree,
      'price': price,
      'images': images,
    };
  }


  factory AddOrEditToppingRequestModel.fromJson(Map<String, dynamic> json) {
    return AddOrEditToppingRequestModel(
      name: json['name'],
      description: json['description'],
      productId: json['product_id'],
      isFree: json['is_free'],
      price: json['price'],
      images: json['images'],
    );
  }
}