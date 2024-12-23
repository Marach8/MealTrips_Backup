import 'package:mealtrips_vendor_v2/global_export.dart';

final orderDetailProvider = StateNotifierProvider<OrderDetailsNotifier,
    AsyncValue<AuthResponseModel?>>((ref) {
  return OrderDetailsNotifier(ref);
});

class OrderDetailsNotifier extends StateNotifier<AsyncValue<AuthResponseModel?>> {
  OrderDetailsNotifier(this.ref)
    : orderRepo = ref.read(orderRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final OrderRepo orderRepo;

  GooglePlacesResponseModel? googlePlaces;
  PlaceDetailsResponseModel? _particularPlace;
  RiderStatusResponseModel? riderStatusResponse;

  Future<GenericResponseModel> requestDispatcher({
    required String orderUid,
    required String locationId
  }) async {
    state = const AsyncLoading();
    try{

      final response1 = await fetchDetailsOfAPlace(locationId);
      if(!response1.isSuccessful!){
        throw response1.responseMessage ?? MealTripsOtherStrings.ERR_OCCURED;
      }

      final userData = ref.read(homeDetailsProvider.notifier).getVendorProfile;

      if((userData?.data?.phone ?? '').isEmpty){
        throw MealTripsOtherStrings.ADD_PHONE_NO_2_PROCEED;
      }

      final model = RequestDispatcherModel(
        address: userData?.data?.address ?? '',
        longitude: _particularPlace?.result?.geometry?.location?.lng.toString() ?? '',
        latitude: _particularPlace?.result?.geometry?.location?.lat.toString() ?? '',
        contactPhoneNumber: userData?.data?.phone ?? '',
        contactName: userData?.data?.profile?.businessName ?? '',
        orderUid: orderUid
      );

      final response = await orderRepo.requestDispatcher(data: model);

      final result = response.when(
        successful: (result){
          ref.read(homeDetailsProvider.notifier).fetchAllOrders();
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
      );

      return result;
    }
    catch (e){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: e.toString()
      );
    }
    finally{state = const AsyncData(null);}
  }



  Future<GenericResponseModel> fetchGooglePlaces(String text) async {
    state = const AsyncLoading();
    try{
      final response = await orderRepo.fetchGooglePlaces(text: text);

      final result = response.when(
        successful: (result){
          googlePlaces = result.data;
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
      );

      return result;
    }
    catch (_){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{state = const AsyncData(null);}
  }



  Future<GenericResponseModel> fetchDetailsOfAPlace(String locationId) async {
    state = const AsyncLoading();
    try{
      final response = await orderRepo.fetchDetailsOfAPlace(text: locationId);

      final result = response.when(
        successful: (result){
          _particularPlace = result.data;
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
      );

      return result;
    }
    catch (_){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{state = const AsyncData(null);}
  }



  Future<GenericResponseModel> getRiderStatusForAnOrder(String orderUid) async {
    final identity = '$orderUid${MealTripsOtherStrings.PROCESSING}';
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(identity),
      value: true, ref: ref
    );
    try{
      final response = await orderRepo.getRiderStatusForAnOrder(orderUid: orderUid);

      final result = response.when(
        successful: (result){
          riderStatusResponse = result.data;
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
      );

      return result;
    }
    catch (_){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{ref.invalidate(globalBooleanProvider(identity));}
  }
}
