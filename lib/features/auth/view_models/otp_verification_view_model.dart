import 'package:mealtrips_vendor_v2/global_export.dart';

final otpVerificationProvider = 
  StateNotifierProvider<OTPVerificationNotifier, AsyncValue<OtpVerificationModel?>>(
    (ref) => OTPVerificationNotifier(ref)
);

class OTPVerificationNotifier extends StateNotifier<AsyncValue<OtpVerificationModel?>> {
  OTPVerificationNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<void> verifyOTP({
    required String email,
    required String code,
    required BuildContext context
  }) async {
    final verifyOTPModel = OtpVerificationModel(email: email, code: code);

    final response = await authRepository.verifyOTP(data: verifyOTPModel);

    response.when(
      successful: (result) async {
        final responseMessage = result.data?.responseMessage;
        showMaterialBannerNotification(
          context: context,
          isFailure: false,
          content: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
        );
        state = AsyncData(OtpVerificationModel(email: email, code: code));

        await Future.delayed(const Duration(seconds: 4)).then(
          (_) => context.goNamed(MealTripsRouteStrings.SIGN_IN)
        );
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
