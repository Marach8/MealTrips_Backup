import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/other_providers/app_viewmodel.dart';

final comboProvider = ChangeNotifierProvider<ComboFormViewmodel>((ref) {
  return ComboFormViewmodel(ref);
});

class ComboFormViewmodel extends AppViewModel {
  ComboFormViewmodel(this.ref);
  final Ref ref;

  bool _isRequired = false;
  bool get isRequired => _isRequired;

  String? itemName;
  String? itemPrice;

  final List<ComboModel> _items = [];
  List<ComboModel> get items => _items;

  String? get errorMsg {
    if (itemName == null || itemName!.isEmpty) {
      return 'Item name is required';
    } else if (!_isRequired && (itemPrice == null || itemPrice!.isEmpty)) {
      return 'Item price is required';
    } else {
      return null;
    }
  }

  bool get canAdd => error == null;

  void setIsRequired(bool value) {
    if (value) {
      itemPrice = null;
    }
    _isRequired = value;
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
    _isRequired = false;
    notifyListeners();
  }

  bool addItem() {
    if (canAdd) {
      _items.add(ComboModel(
        name: itemName!,
        price: int.tryParse(itemPrice ?? '0'),
        isRequired: _isRequired,
      ));
      notifyListeners();
      return true;
    } else {
      return false;
    }
  }

  void populateItems(List<ComboItem> combos) {
    _items.clear();
    _items.addAll(combos
        .map(
          (e) => ComboModel(
              name: e.name ?? '',
              isRequired: e.isRequired == 1,
              price: e.price),
        )
        .toList());
    notifyListeners();
  }

  void removeItem(ComboModel combo) {
    _items.remove(combo);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    clearItem();
  }
}

class ComboModel {
  final String name;
  final int? price;
  final bool isRequired;

  ComboModel({
    required this.name,
    this.price,
    required this.isRequired,
  });
}
