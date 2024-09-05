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

  Future<void> resetPassword({
    required String email,
    required String password,
    required String code,
    required String confirmPassword,
    required BuildContext context
  }) async {
    state = const AsyncLoading();
    final resetPasswordModel =  ResetPasswordModel(
      email: email,
      code: code,
      password: password,
      confirmPassword: confirmPassword,
    );

    final response = await authRepository.resetPassword(data: resetPasswordModel);

    response.when(
      successful: (result) async{
        final responseMessage = result.data?.responseMessage;
        
        await showSuccessOrFailureMaterialBannerNotification(
          context: context,
          isFailure: false,
          content: responseMessage ?? MealTripsOtherStrings.PSWRD_RESET_SUCCESS
        ).then(
          (_) {
            state = AsyncData(result.data);
            context.pushNamed(MealTripsRouteStrings.RESET_PSWRD_SUCCESS);
          }
        );
      },
      error: (error) async {
        final responseMessage = error.error.message;
        await showSuccessOrFailureMaterialBannerNotification(
          context: context,
          isFailure: true,
          content: responseMessage
        ).then(
          (_) => state = AsyncError(error, StackTrace.current)
        );
      },
    );
  }
}
