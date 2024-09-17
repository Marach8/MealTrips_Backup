import 'package:mealtrips_vendor_v2/global_export.dart';

final globalIntProvider = StateProvider.family<int, String>(
  (_, __) => 0
);



final globalStringProvider = StateProvider.family<String, String>(
  (_, __) => MealTripsOtherStrings.EMPTY_STRING
);



final globalBooleanProvider = StateProvider.family<bool?, String>(
  (_, __) => null
);



final globalImageFileProvider = StateProvider.family<File?, String>(
  (_, __) => null
);



final globalPageControllerProvider = StateProvider.family.autoDispose<PageController, String>(
  (_, __) => PageController()
);



final globalObjectProvider = StateProvider.family<dynamic, String>(
  (_, __) => null
);



final globalTextEditingControllerProvider = StateProvider.family.autoDispose<TextEditingController, String>(
  (_, __) => TextEditingController()
);