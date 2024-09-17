class AddToppingRequestModel {
  final String name;
  final String description;
  final int? productId;
  final bool isFree;
  final int price;
  final String image;

  AddToppingRequestModel({
    required this.name,
    required this.description,
    this.productId,
    required this.isFree,
    required this.price,
    required this.image,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'product_id': productId,
      'is_free': isFree,
      'price': price,
      'image': image,
    };
  }


  factory AddToppingRequestModel.fromJson(Map<String, dynamic> json) {
    return AddToppingRequestModel(
      name: json['name'],
      description: json['description'],
      productId: json['product_id'],
      isFree: json['is_free'],
      price: json['price'],
      image: json['image'],
    );
  }
}