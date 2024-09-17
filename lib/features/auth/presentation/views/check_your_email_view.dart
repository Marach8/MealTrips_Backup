import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCheckYourEmailScreen extends ConsumerWidget {
  final String userEmail;
  const MealTripsCheckYourEmailScreen({
    super.key,
    required this.userEmail
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resendCodeState = ref.watch(resendEmailVrfcnOTPProvider);
    final isLoading = resendCodeState is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
            text: MealTripsOtherStrings.FORGOT_PSWRD,
          ),
          
          body: Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const MealTripsImageLoaderWidget(
                      imagePath: MealTripsImageStrings.CHECK_EMAIL_ICON,
                    ),
                    Gap(60.h),
                    Text(
                      MealTripsOtherStrings.CHECK_YOUR_MAIL,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    Text(
                      MealTripsOtherStrings.ENTER_EMAIL_TO_PROCEED,
                      maxLines: 10,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Gap(40.h),
                    MealTripsElevatedButtonWidget(
                      showLoading: isLoading,
                      padding: EdgeInsets.zero,
                      onPressed: (){
                        context.pushNamed(
                          MealTripsRouteStrings.ENTER_OTP,
                          extra: [false, userEmail]
                        );
                      },
                      buttonTitle: MealTripsOtherStrings.ENTER_CODE,
                    ),
        
                    Gap(40.h),
                    Consumer(
                      builder: (_, ref, __) {
                        final timeRemaining = ref.watch(otpExpirationTimerProvider);                      
                        final timerData = timeRemaining.asData?.value;
                        final formattedTime = MealTripsHelperFunctions.formatTime(timerData);
                        return Text(
                          formattedTime,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: MealTripsColors.brandOrange
                          ),
                        );
                      }
                    ),
        
                    Gap(20.h),
                    Consumer(
                      builder: (_, ref, __) {
                        final showResendBttn = ref.watch(globalBooleanProvider(MealTripsOtherStrings.RESEND_CODE)) ?? false;
                        return MealTripsAnimatedCrossFadeWidget(
                          condition: showResendBttn,
                          secondChild: const SizedBox.shrink(),
                          firstChild: GestureDetector(
                            onTap: () async{
                              ref.invalidate(otpExpirationTimerProvider);
                              final response = await ref.read(resendEmailVrfcnOTPProvider.notifier)
                                .resendVerificationCode(email: userEmail);
                              if(context.mounted){
                                await showSuccessOrFailureNotification(context: context, response: response);
                              }
                            },
                            child: Text(
                              MealTripsOtherStrings.RESEND_CODE,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: MealTripsColors.black,
                                fontWeight: MealTripsFontWeights.bold
                              ),
                            ),
                          ),
                        );
                      }
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}