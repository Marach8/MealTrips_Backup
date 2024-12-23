import 'package:mealtrips_vendor_v2/global_export.dart';

extension FunctionsExtensions on Function {
  static final Map<Function, Timer?> _debounceTimers = {};

  void debounce(int milliseconds) {
    _debounceTimers[this]?.cancel();

    _debounceTimers[this] = Timer(Duration(milliseconds: milliseconds), () => this());
  }

  void cancelDebounce() {
    _debounceTimers[this]?.cancel();
    _debounceTimers.remove(this);
  }
}