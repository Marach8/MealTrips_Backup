import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class AuthRepo {
  Future<ApiResponse<AuthResponseModel>> register({required RegistrationModel data});

  Future<ApiResponse<AuthResponseModel>> login({required LoginModel data});

  Future<void> sendVendorisActiveSignal({required bool isActive});

  Future<ApiResponse<AuthResponseModel>> verifyUserEmail({required CodeVerificationModel data});

  Future<ApiResponse<GenericResponseModel>> resendEmailVerificationCode({required ResendCodeModel data});

  Future<ApiResponse<GenericResponseModel>> sendResetPasswordVerificationCode({required ResendCodeModel data});

  Future<ApiResponse<GenericResponseModel>> verifyResetPasswordEmail({required CodeVerificationModel data});

  Future<ApiResponse<GenericResponseModel>> resetPassword({required ResetPasswordModel data});

  Future<ApiResponse<AuthResponseModel>> continueWithGoogle();

  Future<void> addAuthorization();

  void removeAuthorization();
}
