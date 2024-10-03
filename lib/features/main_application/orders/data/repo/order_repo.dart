
import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class OrderRepo {

  Future<ApiResponse<dynamic>> requestDispatcher();

  Future<void> addAuthorization();

  void removeAuthorization();
}