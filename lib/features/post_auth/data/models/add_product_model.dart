class AddProductRequestModel {
  final String name;
  final String description;
  final String type;
  final int categoryId;
  final String price;
  final List<String> images;
  final List<String>? toppings;

  AddProductRequestModel({
    required this.name,
    required this.description,
    required this.type,
    required this.categoryId,
    required this.price,
    required this.images,
    this.toppings
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'type': type,
      'category_id': categoryId,
      'price': price,
      'images': images,
      'toppings': toppings
    };
  }

}