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

      marach.log(response.data.toString());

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
}