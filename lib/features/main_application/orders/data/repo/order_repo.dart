
import 'package:mealtrips_vendor_v2/features/main_application/orders/data/models/single_order_model.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class OrderRepo {

  Future<ApiResponse<GenericResponseModel>> requestDispatcher({
    required String orderUid
  });

  Future<ApiResponse<GooglePlacesResponseModel>> fetchGooglePlaces({
    required String text
  });

  Future<ApiResponse<PlaceDetailsResponseModel>> fetchDetailsOfAPlace({
    required String text
  });

  Future<ApiResponse<RiderStatusResponseModel>> getRiderStatusForAnOrder({
    required String orderUid
  });

  Future<ApiResponse<SingleOrderModel>> getOrder({
    required String orderUid
  });

  Future<void> addAuthorization();

  void removeAuthorization();
}