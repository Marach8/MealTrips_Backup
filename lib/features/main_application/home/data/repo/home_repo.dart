import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class HomeRepo {
  
  Future<ApiResponse<AllOrdersResponseModel>> getAllOrders();

  Future<ApiResponse<dynamic>> getAParticularOrder({required String uid});

  Future<ApiResponse<AllOrdersResponseModel>> acceptOrder({required String uid});

  Future<ApiResponse<AllOrdersResponseModel>> rejectOrder({
    required String uid, required String reason
  });

  Future<ApiResponse<WalletBalanceModel>> getVendorBalance();

  Future<void> addAuthorization();

  void removeAuthorization();
}