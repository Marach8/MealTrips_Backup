import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final authRepoProvider = Provider<AuthRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return AuthRepoImpl(networkService, ref);
});

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(this.networkService, this.ref);

  final NetworkService networkService;
  final Ref ref;

  @override
  Future<ApiResponse<AuthResponseModel>> register(
    {required RegistrationModel data}) async {
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.REGISTER,
        data: data.toJson()
      );

      return Successful(
        data: AuthResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }


  @override
  Future<ApiResponse<AuthResponseModel>> login(
    {required LoginModel data}) async {
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.LOGIN,
        data: data.toJson(),
      );

      final loginResponse = AuthResponseModel.fromJson(response.data);

      return Successful(data: loginResponse);
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    }
  }
  

  @override
  Future<ApiResponse<AuthResponseModel>> verifyUserEmail(
    {required CodeVerificationModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.VERIFY_EMAIL,
        data: data.toJson()
      );

      return Successful(
        data: AuthResponseModel.fromJson(response.data),
      );
    } catch (e) {
      marach.log(e.toString());
      return Error(error: MealTripsException.getException(e));
    }
  }
  
  
  @override
  Future<ApiResponse<GenericResponseModel>> resendEmailVerificationCode(
    {required ResendCodeModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.RESEND_EMAIL_VRFCTN_CODE,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> sendResetPasswordVerificationCode(
    {required ResendCodeModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.REQUEST_RESET_PSWRD,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }


  @override
  Future<ApiResponse<GenericResponseModel>> verifyResetPasswordEmail(
    {required CodeVerificationModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.VERIFY_RESET_PSWRD_CODE,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }


  @override
  Future<ApiResponse<GenericResponseModel>> resetPassword(
    {required ResetPasswordModel data}) async{
    try {
      final response = await networkService.formDataRequest(
        MealTripsRequestUrlStrings.RESET_PASSWORD,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }
  
  
  @override
  Future<ApiResponse<AuthResponseModel>> continueWithGoogle() async{
    GoogleSignIn googleSignIn = GoogleSignIn();

    try {
      final googleUser = await googleSignIn.signIn();
      final googleAuth = await googleUser?.authentication;
      final accessToken = googleAuth?.accessToken;

      final response = await networkService.post(
        MealTripsRequestUrlStrings.GOOGLE_AUTH,
        data: {
          MealTripsOtherStrings.ACCESS_TOKEN: accessToken,
          'role': 'vendor'
        }
      );
      
      return Successful(
        data: AuthResponseModel.fromJson(response.data),
      );
    } catch (e) {
      marach.log(e.toString());
      return Error(error: MealTripsException.getException(e));
    }
  }



  @override
  Future<void> sendVendorisActiveSignal({required bool isActive}) async{
    await addAuthorization();
    try {
      networkService.post(
        MealTripsRequestUrlStrings.GET_VENDOR_IS_ACTIVE,
        data: {'is_online': isActive}
      );

    } catch (_) {}
  }
  
  
  @override
  Future<void> addAuthorization() async {
    final accessToken = await ref.read(robinStorageProvider).get(
      MealTripsOtherStrings.ACCESS_TOKEN
    );
    if(accessToken != null){
      networkService.addAuthorization(accessToken);
    }
  }
  
  @override
  void removeAuthorization() {
    networkService.removeAuthorization();
  }
}