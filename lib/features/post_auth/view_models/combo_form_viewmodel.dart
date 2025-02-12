import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/other_providers/app_viewmodel.dart';

final comboProvider = ChangeNotifierProvider<ComboFormViewmodel>((ref) {
  return ComboFormViewmodel(ref);
});

class ComboFormViewmodel extends AppViewModel {
  ComboFormViewmodel(this.ref);
  final Ref ref;

  bool _isOptional = false;
  bool get isOptional => _isOptional;

  String? itemName;
  String? itemPrice;

  final List<ComboModel> _items = [];
  List<ComboModel> get items => _items;

  String? get errorMsg {
    if (itemName == null || itemName!.isEmpty) {
      return 'Item name is required';
    } else if (!_isOptional && (itemPrice == null || itemPrice!.isEmpty)) {
      return 'Item price is required';
    } else {
      return null;
    }
  }

  bool get canAdd => error == null;

  void setIsOptional(bool value) {
    if (value) {
      itemPrice = null;
    }
    _isOptional = value;
    notifyListeners();
  }

  void populateName(String value) {
    itemName = value;
    notifyListeners();
  }

  void populatePrice(String value) {
    itemPrice = value;
    notifyListeners();
  }

  void clearItem() {
    itemName = null;
    itemPrice = null;
    _isOptional = false;
    notifyListeners();
  }

  bool addItem() {
    if (canAdd) {
      _items.add(ComboModel(
        name: itemName!,
        price: int.tryParse(itemPrice ?? '0'),
        isOptional: _isOptional,
      ));
      notifyListeners();
      return true;
    } else {
      return false;
    }
  }

  void clear() {
    _items.clear();
    clearItem();
  }
}

class ComboModel {
  final String name;
  final int? price;
  final bool isOptional;

  ComboModel({
    required this.name,
    this.price,
    required this.isOptional,
  });
}
