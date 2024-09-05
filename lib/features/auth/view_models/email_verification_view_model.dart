import 'package:mealtrips_vendor_v2/global_export.dart';

final emailVerificationProvider = 
  StateNotifierProvider<EmailVerificationNotifier, AsyncValue<CodeVerificationModel?>>(
    (ref) => EmailVerificationNotifier(ref)
);

class EmailVerificationNotifier extends StateNotifier<AsyncValue<CodeVerificationModel?>> {
  EmailVerificationNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<void> verifyUserEmail({
    required String email,
    required String code,
    required BuildContext context
  }) async {
    state = const AsyncLoading();
    final verifyModel = CodeVerificationModel(email: email, code: code);

    final response = await authRepository.verifyUserEmail(data: verifyModel);

    response.when(
      successful: (result) async {
        final responseMessage = result.data?.responseMessage;

        await showSuccessOrFailureMaterialBannerNotification(
          context: context,
          isFailure: false,
          content: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
        ).then(
          (_) {
            state = AsyncData(CodeVerificationModel(email: email, code: code));
            context.goNamed(MealTripsRouteStrings.SIGN_IN);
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
