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

  // LoginResponseModel? _loggedInUserData;

  // LoginResponseModel? get  getLoggedInUserData => _loggedInUserData;

  // set setLoggedInUserData(LoginResponseModel? value) {
  //   _loggedInUserData = value;
  // }

  // Future<GenericResponseModel> getAllOrders() async {
  //   state = const AsyncLoading();
  //   final response = await orderRepo.getAllOrders();

  //   final result = await response.when(
  //     successful: (result) async{
  //       marach.log(result.data?.data.toString()?? '');
  //       return GenericResponseModel(
  //         isSuccessful: true,
  //         responseMessage: MealTripsOtherStrings.SUCCESSFUL
  //       );
  //     },

  //     error: (error) async {
  //       final responseMessage = error.error.message;
  //       state = AsyncError(error, StackTrace.current);
  //       return GenericResponseModel(
  //         isSuccessful: false,
  //         responseMessage: responseMessage
  //       );
  //     },
  //   );

  //   return result;
  // }
}
