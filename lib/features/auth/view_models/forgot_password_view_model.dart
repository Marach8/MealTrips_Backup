import 'package:mealtrips_vendor_v2/global_export.dart';

final forgotPasswordProvider = StateNotifierProvider<ForgotPasswordNotifier,
    AsyncValue<GenericResponseModel?>>((ref) {
  return ForgotPasswordNotifier(ref);
});

class ForgotPasswordNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  ForgotPasswordNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<GenericResponseModel> sendForgotPasswordVerificationCode({required String email}) async {
    state = const AsyncLoading();
    final forgotPasswordModel = ResendCodeModel(email: email,);

    final response = await authRepository.sendResetPasswordVerificationCode(data: forgotPasswordModel);

    final result = response.when(
      successful: (result) async{
        final responseMessage = result.data?.responseMessage;
        state = AsyncData(result.data);

        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: responseMessage ?? MealTripsOtherStrings.CODE_SENT
        );
      },

      error: (error) async{
        final responseMessage = error.error.message;
        state = AsyncError(error, StackTrace.current);

        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: responseMessage
        );
      },
    );
    
    return result;
  }


  Future<GenericResponseModel> verifyResetPasswordEmail({
    required String email,
    required String code,
  }) async {
    state = const AsyncLoading();
    final verificationModel =  CodeVerificationModel(email: email, code: code);

    final response = await authRepository.verifyResetPasswordEmail(data: verificationModel);

    final result = await response.when(
      successful: (result) async{
        final responseMessage = result.data?.responseMessage;
        state = AsyncData(result.data);
                
        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: responseMessage ?? MealTripsOtherStrings.CODE_SENT
        );
      },
      error: (error) async{
        final responseMessage = error.error.message;
        state = AsyncError(error, StackTrace.current);

        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: responseMessage
        );
      },
    );

    return result;
  }
}
