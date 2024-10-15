import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class AccountRepo {
  Future<ApiResponse<GenericResponseModel>> getVendorTxns();

  Future<ApiResponse<LogoutResponseModel>> logout();

  Future<ApiResponse<VendorProfileResponseModel>> updatePersonalDetails(
    {required UpdatePersonalDetailsModel data});

  Future<ApiResponse<VendorProfileResponseModel>> updateBusinessDetails(
    {required UpdateBusinessDetailsModel data});

  Future<ApiResponse<dynamic>> getAllVouchers();

  Future<ApiResponse<dynamic>> toggleVoucherActivation({required String voucherId});

  Future<ApiResponse<CreateVoucherResponseModel>> createVoucher(
    {required CreateVoucherRequestModel data});

  Future<void> addAuthorization();

  void removeAuthorization();
}
