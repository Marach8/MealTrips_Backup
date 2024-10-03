import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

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


  Future<GenericResponseModel> requestDispatcher() async {
    state = const AsyncLoading();
    final response = await orderRepo.requestDispatcher();

    final result = await response.when(
      successful: (result) async{
        state = const AsyncData(null);
        
        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL
        );
      },

      error: (error) async {
        final responseMessage = error.error.message;
        state = AsyncError(error, StackTrace.current);

        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: responseMessage
        );
      },
    );

    return result;
  }
}
