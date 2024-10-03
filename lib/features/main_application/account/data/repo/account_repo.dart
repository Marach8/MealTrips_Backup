import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class AccountRepo {
  Future<ApiResponse<GenericResponseModel>> getVendorTxns();

  Future<ApiResponse<LogoutResponseModel>> logout();

  Future<ApiResponse<VendorProfileResponseModel>> updatePersonalDetails(
    {required UpdatePersonalDetailsModel data});

  Future<ApiResponse<VendorProfileResponseModel>> updateBusinessDetails(
    {required UpdateBusinessDetailsModel data
  });

  Future<void> addAuthorization();

  void removeAuthorization();
}
