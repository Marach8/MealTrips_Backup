import 'package:get_it/get_it.dart';
import 'package:mealtrips_vendor_v2/core/config/config.dart';



final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<NetworkService>(() => NetworkService());
}