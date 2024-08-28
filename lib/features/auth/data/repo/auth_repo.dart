import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class AuthRepo {
  Future<ApiResponse<GenericResponseModel>> register({required RegistrationModel data});

  Future<ApiResponse<LoginModel>> login({required String email, required String password});

  Future<ApiResponse<GenericResponseModel>> verifyOTP({required OtpVerificationModel data});

  Future<ApiResponse<GenericResponseModel>> resendVerificationCode({required ResendCodeModel data});
}
