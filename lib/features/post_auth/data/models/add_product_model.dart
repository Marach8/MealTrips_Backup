class AddOrEditProductRequestModel {
  final String name;
  final String description;
  final String type;
  final int categoryId;
  final String price;
  final String? uid;
  final List<String> images;
  final List<String>? toppings;

  AddOrEditProductRequestModel({
    required this.name,
    required this.description,
    required this.type,
    required this.categoryId,
    required this.price,
    required this.images,
    this.toppings,
    this.uid
  });

  Map<String, dynamic> toJsonAddWithToppings() {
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


  Map<String, dynamic> toJsonAddWithoutToppings() {
    return {
      'name': name,
      'description': description,
      'type': type,
      'category_id': categoryId,
      'price': price,
      'images': images,
      //'toppings': toppings
    };
  }



  Map<String, dynamic> toJsonEdit() {
    return {
      'name': name,
      'description': description,
      'type': type,
      'category_id': categoryId,
      'price': price,
      'images': images,
    };
  }
}