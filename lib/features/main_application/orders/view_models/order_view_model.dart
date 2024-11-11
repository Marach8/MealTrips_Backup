import 'package:mealtrips_vendor_v2/global_export.dart';

final orderDetailProvider = StateNotifierProvider<OrderDetailsNotifier,
    AsyncValue<LoginResponseModel?>>((ref) {
  return OrderDetailsNotifier(ref);
});

class OrderDetailsNotifier extends StateNotifier<AsyncValue<LoginResponseModel?>> {
  OrderDetailsNotifier(this.ref)
    : orderRepo = ref.read(orderRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final OrderRepo orderRepo;


  Future<GenericResponseModel> requestDispatcher(String orderUid) async {
    state = const AsyncLoading();
    try{
      final response = await orderRepo.requestDispatcher(orderUid: orderUid);

      final result = response.when(
        successful: (result) => GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL
        ),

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
}
