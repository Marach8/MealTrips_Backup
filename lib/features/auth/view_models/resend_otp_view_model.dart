import 'package:mealtrips_vendor_v2/global_export.dart';

final resendOTPProvider = 
  StateNotifierProvider<ResendOTPNotifier, AsyncValue<ResendCodeModel?>>(
    (ref) => ResendOTPNotifier(ref)
);

class ResendOTPNotifier extends StateNotifier<AsyncValue<ResendCodeModel?>> {
  ResendOTPNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<void> resendVerificationCode({
    required String email,
    required BuildContext context
  }) async {
    final resendCodeModel = ResendCodeModel(email: email);

    final response = await authRepository.resendVerificationCode(data: resendCodeModel);

    response.when(
      successful: (result) async {
        final responseMessage = result.data?.responseMessage;
        showMaterialBannerNotification(
          context: context,
          isFailure: false,
          content: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
        );
        state = const AsyncData(null);
      },
      error: (error) {
        final responseMessage = error.error.message;
        showMaterialBannerNotification(
          context: context,
          isFailure: true,
          content: responseMessage
        );
        state = AsyncError(error, StackTrace.current);
      },
    );
  }
}