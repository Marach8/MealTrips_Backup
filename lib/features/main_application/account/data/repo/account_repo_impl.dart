import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final accountRepoProvider = Provider<AccountRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return AccountRepoImpl(networkService, ref);
});

class AccountRepoImpl implements AccountRepo {
  AccountRepoImpl(this.networkService, this.ref);

  final NetworkService networkService;
  final Ref ref;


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

  
  @override
  Future<ApiResponse<GenericResponseModel>> getVendorTxns() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_VENDOR_TXNS
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }


  @override
  Future<ApiResponse<LogoutResponseModel>> logout() async {
    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.LOGOUT
      );
      final logoutResponse = LogoutResponseModel.fromJson(response.data);

      return Successful(data: logoutResponse);
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }



  @override
  Future<ApiResponse<VendorProfileResponseModel>> updateBusinessDetails(
    {required UpdateBusinessDetailsModel data}) async {

    await addAuthorization();
    try {
      final response = await networkService.put(
        MealTripsRequestUrlStrings.UPDATE_BIZ_DETAILS,
        data: data.toJson()
      );

      return Successful(
        data: VendorProfileResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }



  @override
  Future<ApiResponse<VendorProfileResponseModel>> updatePersonalDetails(
    {required UpdatePersonalDetailsModel data}) async {

    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.UPDATE_PRSNL_DETAILS,
        data: data.toJson()
      );

      return Successful(
        data: VendorProfileResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  

  
  @override
  Future<ApiResponse<GetVendorVouchersResponseModel>> getAllVouchers()async {
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.FETCH_VOUCHERS
      );

      return Successful(
        data: GetVendorVouchersResponseModel.fromJson(response.data)
      );
    } catch (e) {
      marach.log(e.toString());
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> toggleVoucherActivation({required String voucherId})async{
    await addAuthorization();
    try {
      final response = await networkService.patch(
        MealTripsRequestUrlStrings.TOGGLE_OR_DELETE_VOUCHER + voucherId
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }



  @override
  Future<ApiResponse<GenericResponseModel>> deleteVoucher({required String voucherId})async{
    await addAuthorization();
    try {
      final response = await networkService.delete(
        MealTripsRequestUrlStrings.TOGGLE_OR_DELETE_VOUCHER + voucherId
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  } 



  @override
  Future<ApiResponse<CreateVoucherResponseModel>> createVoucher(
    {required CreateOrEditVoucherRequestModel data})async{
    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.CREATE_VOUCHER,
        data: data.toCreateJson()
      );

      return Successful(
        data: CreateVoucherResponseModel.fromJson(response.data)
      );
    } catch (e) {
      marach.log(e.toString());
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    } 
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> editVoucher(
    {required String voucherId, required CreateOrEditVoucherRequestModel data}) async{
    await addAuthorization();
    try {
      final response = await networkService.put(
        MealTripsRequestUrlStrings.TOGGLE_OR_DELETE_VOUCHER + voucherId,
        data: data.toEditJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    } 
  }
  


  @override
  Future<ApiResponse<GetProgramsResponseModel>> getActiveReferralPrograms() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_ACTIVE_PROGRAMS
      );

      return Successful(
        data: GetProgramsResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GetEarningsResponseModel>> getEarnings(
    {required String programCode}) async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_EARNINGS + programCode
      );

      return Successful(
        data: GetEarningsResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> getReferralLink() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_REFFERAL_CODE
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<MyReferralsResponseModel>> getReferrals() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_REFERRALS
      );

      return Successful(
        data: MyReferralsResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> getPhoneCallNumber() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_CALL_NO
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  

  
  @override
  Future<ApiResponse<GenericResponseModel>> getWhatsAppNumber() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_CHAT_NO
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> callSupport(
    {required String url}) async{
    try {
      final response = await networkService.get(url);

      return Successful(
        data: GenericResponseModel.fromJson(response.data)
      );
    } catch (e) {
      marach.log(e.toString());
      return Error(
        error: MealTripsException.getException(e),
      );
    } 
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> chatWithSupport(
    {required String url})async {
    try {
      final response = await networkService.get(url);

      return Successful(
        data: GenericResponseModel.fromJson(response.data)
      );
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } 
  }
}