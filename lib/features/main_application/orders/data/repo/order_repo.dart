
import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class OrderRepo {

  Future<ApiResponse<GenericResponseModel>> requestDispatcher({
    required RequestDispatcherModel data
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

  Future<void> addAuthorization();

  void removeAuthorization();
}