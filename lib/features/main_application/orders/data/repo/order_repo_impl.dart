import 'package:mealtrips_vendor_v2/features/main_application/orders/data/models/order_model.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final orderRepoProvider = Provider<OrderRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return OrderRepoImpl(networkService, ref);
});

class OrderRepoImpl implements OrderRepo {
  OrderRepoImpl(this.networkService, this.ref);

  final NetworkService networkService;
  final Ref ref;
  
  // @override
  // Future<ApiResponse<AllOrdersResponseModel>> rejectOrder(
  //   {required String uid})async{
      
  //   await addAuthorization();
  //   try {
  //     final response = await networkService.get(
  //       MealTripsRequestUrlStrings.REJECT_ORDER + uid,
  //     );

  //     removeAuthorization();
      
  //     return Successful(
  //       data: AllOrdersResponseModel.fromJson(response.data),
  //     );
  //   } catch (e) {
  //     removeAuthorization();
  //     return Error(error: MealTripsException.getException(e));
  //   }
  // }

  
  @override
  Future<void> addAuthorization() async {
    final accessToken = await ref.read(robinStorageProvider).get(
      MealTripsOtherStrings.ACCESS_TOKEN
    );
    networkService.addAuthorization(accessToken);
  }
  

  @override
  void removeAuthorization() {
    networkService.removeAuthorization();
  }
}
