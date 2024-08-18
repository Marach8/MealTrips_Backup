import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';

final globalIntProvider = StateProvider.family<int, String>(
  (_, __) => 0
);



final globalStringProvider = StateProvider.family<String, String>(
  (_, __) => MealTripsOtherStrings.emptyString
);



final globalBooleanProvider = StateProvider.family<bool?, String>(
  (_, __) => null
);