import 'package:mealtrips_vendor_v2/global_export.dart';

final authRepoProvider = Provider<AuthRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return AuthRepoImpl(networkService);
});

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(this.networkService);

  final NetworkService networkService;

  @override
  Future<ApiResponse<GenericResponseModel>> register(
    {required RegistrationModel data}) async {
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.REGISTER,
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
  Future<ApiResponse<LoginModel>> login(
      {required String email, required String password}) async {
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.LOGIN,
        data: {},
      );

      return Successful(data: response.data);
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    }
  }
  
  @override
  Future<ApiResponse<GenericResponseModel>> verifyOTP(
    {required OtpVerificationModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.VERIFY_EMAIL,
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
  Future<ApiResponse<GenericResponseModel>> resendVerificationCode(
    {required ResendCodeModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.RESEND_VRFCTN_CODE,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }
}
