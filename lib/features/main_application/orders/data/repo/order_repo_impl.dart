import 'package:mealtrips_vendor_v2/features/main_application/orders/data/models/single_order_model.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

final orderRepoProvider = Provider<OrderRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return OrderRepoImpl(networkService, ref);
});

class OrderRepoImpl implements OrderRepo {
  OrderRepoImpl(this.networkService, this.ref);

  final NetworkService networkService;
  final Ref ref;

  @override
  Future<void> addAuthorization() async {
    final accessToken = await ref
        .read(robinStorageProvider)
        .get(MealTripsOtherStrings.ACCESS_TOKEN);
    networkService.addAuthorization(accessToken);
  }

  @override
  void removeAuthorization() {
    networkService.removeAuthorization();
  }

  @override
  Future<ApiResponse<GenericResponseModel>> requestDispatcher({
    required String orderUid
  }) async {
    await addAuthorization();
    try {
      final response = await networkService.post(
          MealTripsRequestUrlStrings.REQUEST_DISPATCHER + orderUid,);

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<GooglePlacesResponseModel>> fetchGooglePlaces(
      {required String text}) async {
    try {
      final response = await Dio().get(
        MealTripsRequestUrlStrings.getPlaces(text),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      return Successful(
        data: GooglePlacesResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }

  @override
  Future<ApiResponse<PlaceDetailsResponseModel>> fetchDetailsOfAPlace(
      {required String text}) async {
    try {
      final response = await Dio().get(
        MealTripsRequestUrlStrings.getAPlaceDetails(text),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      return Successful(
        data: PlaceDetailsResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }

  @override
  Future<ApiResponse<RiderStatusResponseModel>> getRiderStatusForAnOrder(
      {required String orderUid}) async {
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_RIDER_STATUS_FOR_ORDER + orderUid,
      );

      return Successful(
        data: RiderStatusResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<SingleOrderModel>> getOrder(
      {required String orderUid}) async {
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_A_SINGLE_ORDER + orderUid,
      );

      return Successful(
        data: SingleOrderModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }
}
