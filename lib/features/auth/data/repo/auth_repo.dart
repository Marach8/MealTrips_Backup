import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class AuthRepo {
  Future<ApiResponse<GenericResponseModel>> register({required RegistrationModel data});

  Future<ApiResponse<LoginResponseModel>> login({required LoginModel data});

  Future<ApiResponse<LoginResponseModel>> verifyUserEmail({required CodeVerificationModel data});

  Future<ApiResponse<GenericResponseModel>> resendEmailVerificationCode({required ResendCodeModel data});

  Future<ApiResponse<GenericResponseModel>> sendResetPasswordVerificationCode({required ResendCodeModel data});

  Future<ApiResponse<GenericResponseModel>> verifyResetPasswordEmail({required CodeVerificationModel data});

  Future<ApiResponse<GenericResponseModel>> resetPassword({required ResetPasswordModel data});

  Future<ApiResponse<LoginResponseModel>> continueWithGoogle();

  void addAuthorization(String? token);

  void removeAuthorization();
}
