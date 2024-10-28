import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class AccountRepo {
  Future<ApiResponse<GenericResponseModel>> getVendorTxns();

  Future<ApiResponse<LogoutResponseModel>> logout();

  Future<ApiResponse<VendorProfileResponseModel>> updatePersonalDetails(
    {required UpdatePersonalDetailsModel data});

  Future<ApiResponse<VendorProfileResponseModel>> updateBusinessDetails(
    {required UpdateBusinessDetailsModel data});

  Future<ApiResponse<GetVendorVouchersResponseModel>> getAllVouchers();

  Future<ApiResponse<GenericResponseModel>> toggleVoucherActivation({required String voucherId});

  Future<ApiResponse<GenericResponseModel>> deleteVoucher({required String voucherId});

  Future<ApiResponse<MyReferralsResponseModel>> getReferrals();

  Future<ApiResponse<GenericResponseModel>> getWhatsAppNumber();

  Future<ApiResponse<GenericResponseModel>> getPhoneCallNumber();

  Future<ApiResponse<GenericResponseModel>> chatWithSupport({required String url});

  Future<ApiResponse<GenericResponseModel>> callSupport({required String url});

  Future<ApiResponse<GetProgramsResponseModel>>getActiveReferralPrograms();

  Future<ApiResponse<GenericResponseModel>>getReferralLink();

  Future<ApiResponse<GetEarningsResponseModel>> getEarnings({required String programCode});

  Future<ApiResponse<GenericResponseModel>> editVoucher({
    required String voucherId,
    required CreateOrEditVoucherRequestModel data
  });

  Future<ApiResponse<CreateVoucherResponseModel>> createVoucher(
    {required CreateOrEditVoucherRequestModel data});

  Future<void> addAuthorization();

  void removeAuthorization();
}
