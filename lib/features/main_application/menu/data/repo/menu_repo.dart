import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class MenuRepo {
  Future<ApiResponse<WorkingPeriodsResponseModel>> fetchOpeningHours();

  Future<ApiResponse<ToppingsResponseModel>> getToppings();

  Future<ApiResponse<ProductsResponseModel>> getProducts();

  Future<ApiResponse<GenericResponseModel>> activateAProduct({required String uid});

  Future<ApiResponse<GenericResponseModel>> deActivateAProduct({required String uid});

  Future<ApiResponse<GenericResponseModel>> deleteAProduct({required String uid});

  Future<ApiResponse<GenericResponseModel>> editATopping({required AddOrEditToppingRequestModel data});

  Future<ApiResponse<GenericResponseModel>> editAProduct({required AddOrEditProductRequestModel data});

  Future<ApiResponse<GenericResponseModel>> activateOrDeactivateTopping({required String uid});

  Future<ApiResponse<OpenOrClosedResponseModel>> openOrCloseVendorShop();

  Future<ApiResponse<TodayAvailabilityResponseModel>> fetchTodayAvailability();

  Future<ApiResponse<dynamic>> deleteATopping({required String uid});

  Future<void> addAuthorization();

  void removeAuthorization();
}
