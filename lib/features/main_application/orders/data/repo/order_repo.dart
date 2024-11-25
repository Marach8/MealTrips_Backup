
import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class OrderRepo {

  Future<ApiResponse<GenericResponseModel>> requestDispatcher({
    required RequestDispatcherModel data
  });

  Future<void> addAuthorization();

  void removeAuthorization();
}