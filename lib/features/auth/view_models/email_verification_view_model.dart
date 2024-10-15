import 'package:mealtrips_vendor_v2/global_export.dart';

final emailVerificationProvider = 
  StateNotifierProvider<EmailVerificationNotifier, AsyncValue<LoginResponseModel?>>(
    (ref) => EmailVerificationNotifier(ref)
);

class EmailVerificationNotifier extends StateNotifier<AsyncValue<LoginResponseModel?>> {
  EmailVerificationNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<GenericResponseModel> verifyUserEmail({
    required String email,
    required String code,
  }) async {
    state = const AsyncLoading();
    final verifyModel = CodeVerificationModel(email: email, code: code);

    final response = await authRepository.verifyUserEmail(data: verifyModel);

    final result = await response.when(
      successful: (result) async {
        final responseMessage = result.data?.message;
        final accessToken = result.data?.data?.token;
        await ref.read(robinStorageProvider).set(
          MealTripsOtherStrings.ACCESS_TOKEN, 
          accessToken
        );
        MealTripsHelperFunctions.setAProvider(
          provider: globalBooleanProvider(MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE),
          value: false, ref: ref
        );
        state = const AsyncData(null);

        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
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
