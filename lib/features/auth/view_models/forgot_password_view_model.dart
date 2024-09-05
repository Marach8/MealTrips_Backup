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

  Future<void> sendForgotPasswordVerificationCode({
    required String email,
    required BuildContext context
  }) async {
    state = const AsyncLoading();
    final forgotPasswordModel = ResendCodeModel(email: email,);

    final response = await authRepository.sendResetPasswordVerificationCode(data: forgotPasswordModel);

    response.when(
      successful: (result) async{
        final responseMessage = result.data?.responseMessage;
        
        await showSuccessOrFailureMaterialBannerNotification(
          context: context,
          isFailure: false,
          content: responseMessage ?? MealTripsOtherStrings.CODE_SENT
        ).then(
          (_) {
            state = AsyncData(result.data);
            context.pushNamed(
              MealTripsRouteStrings.CHECK_UR_MAIL,
              extra: email
            );
          }
        );
      },
      error: (error) async{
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


  Future<void> verifyResetPasswordEmail({
    required String email,
    required String code,
    required BuildContext context
  }) async {
    state = const AsyncLoading();
    final verificationModel =  CodeVerificationModel(email: email, code: code);

    final response = await authRepository.verifyResetPasswordEmail(data: verificationModel);

    response.when(
      successful: (result) async{
        final responseMessage = result.data?.responseMessage;
        
        await showSuccessOrFailureMaterialBannerNotification(
          context: context,
          isFailure: false,
          content: responseMessage ?? MealTripsOtherStrings.CODE_SENT
        ).then(
          (_) {
            state = AsyncData(result.data);
            context.pushNamed(
              MealTripsRouteStrings.CHANGE_PSWRD,
              extra: [email, code]
            );
          }
        );
      },
      error: (error) async{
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
