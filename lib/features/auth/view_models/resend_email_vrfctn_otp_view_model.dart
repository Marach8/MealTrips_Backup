import 'package:mealtrips_vendor_v2/global_export.dart';

final resendEmailVrfcnOTPProvider = 
  StateNotifierProvider<ResendEmailVrfcnOTPNotifier, AsyncValue<ResendCodeModel?>>(
    (ref) => ResendEmailVrfcnOTPNotifier(ref)
);

class ResendEmailVrfcnOTPNotifier extends StateNotifier<AsyncValue<ResendCodeModel?>> {
  ResendEmailVrfcnOTPNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<void> resendVerificationCode({
    required String email,
    required BuildContext context
  }) async {
    final resendCodeModel = ResendCodeModel(email: email);

    final response = await authRepository.resendEmailVerificationCode(data: resendCodeModel);

    response.when(
      successful: (result) async {
        final responseMessage = result.data?.responseMessage;
        await showSuccessOrFailureMaterialBannerNotification(
          context: context,
          isFailure: false,
          content: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
        ).then(
          (_) => state = const AsyncData(null)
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