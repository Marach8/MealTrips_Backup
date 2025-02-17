import 'package:mealtrips_vendor_v2/features/post_auth/view_models/combo_form_viewmodel.dart';

class AddOrEditProductRequestModel {
  final String name;
  final String description;
  final String type;
  final int categoryId;
  final String price;
  final String? uid;
  final List<String> images;
  final List<String>? toppings;
  final List<ComboModel>? combo;

  AddOrEditProductRequestModel(
      {required this.name,
      required this.description,
      required this.type,
      required this.categoryId,
      required this.price,
      required this.images,
      this.toppings,
      this.combo,
      this.uid});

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
      if (combo != null) 'combo_name': combo!.map((e) => e.name).toList(),
      if (combo != null) 'combo_price': combo!.map((e) => e.price).toList(),
      if (combo != null)
        'combo_is_required': combo!.map((e) => e.isRequired).toList()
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
      if (combo != null) 'combo_name': combo!.map((e) => e.name).toList(),
      if (combo != null) 'combo_price': combo!.map((e) => e.price).toList(),
      if (combo != null)
        'combo_is_required': combo!.map((e) => e.isRequired).toList(),
      if (toppings != null) 'toppings': toppings,
    };
  }
}
