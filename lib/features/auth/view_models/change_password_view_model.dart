import 'package:mealtrips_vendor_v2/global_export.dart';

final resetPasswordProvider = StateNotifierProvider<ResetPasswordNotifier,
    AsyncValue<GenericResponseModel?>>((ref) {
  return ResetPasswordNotifier(ref);
});

class ResetPasswordNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  ResetPasswordNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<GenericResponseModel> resetPassword({
    required String email,
    required String password,
    required String code,
    required String confirmPassword,
  }) async {
    state = const AsyncLoading();
    final resetPasswordModel =  ResetPasswordModel(
      email: email,
      code: code,
      password: password,
      confirmPassword: confirmPassword,
    );

    final response = await authRepository.resetPassword(data: resetPasswordModel);

    final result = await response.when(
      successful: (result) async{
        final responseMessage = result.data?.responseMessage;
        state = AsyncData(result.data);
        
        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: responseMessage ?? MealTripsOtherStrings.PSWRD_RESET_SUCCESS
        );
      },

      error: (error) async {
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
