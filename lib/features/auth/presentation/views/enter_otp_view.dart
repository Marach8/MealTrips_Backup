import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEnterOTPScreen extends ConsumerWidget {
  final bool isVerifyingNewUser;
  final String userEmail;
  const MealTripsEnterOTPScreen({
    super.key,
    required this.isVerifyingNewUser,
    required this.userEmail
  });

  @override
  Widget build(context, ref) {
    final verifyEmailOTPState = ref.watch(emailVerificationProvider);
    final resendEmailVrfctnOTPState = ref.watch(resendEmailVrfcnOTPProvider);
    final verifyResetPasswordOTPState = ref.watch(forgotPasswordProvider);

    final isLoading = verifyEmailOTPState is AsyncLoading ||
          resendEmailVrfctnOTPState is AsyncLoading ||
          verifyResetPasswordOTPState is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: MealTripsAppBarWithBackArrowAndTextOnly(
            text: isVerifyingNewUser
              ? MealTripsOtherStrings.VERIFY_EMAIL
              : MealTripsOtherStrings.FORGOT_PSWRD,
            leading: GestureDetector(
              onTap: () async => await showExitingAScreenConfirmationDialog(context).then(
                (result){
                  if(context.mounted && (result ?? false)){context.pop();}
                }
              ),
              child: Icon(Icons.keyboard_backspace_sharp, color: MealTripsColors.brandBlack)
            ),
          ),
          
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: Column(
              children: [
                Text(
                  MealTripsOtherStrings.ENTER_CODE,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: MealTripsFontWeights.bold,
                    color: MealTripsColors.darkGreen
                  ),
                ),
                Text(
                  MealTripsOtherStrings.CHECK_UR_EMAIL_FOR_CODE,
                  maxLines: 10, textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.lightDark
                  ),
                ),
                Gap(40.h),

                MealTripsOTPFieldsWidget(
                  userEmail: userEmail,
                  isVerifyingNewUser: isVerifyingNewUser, 
                  ref: ref
                ),
                
                Gap(200.h),
                MealTripsElevatedButtonWidget(
                  showLoading: isLoading,
                  //This onpressed does not do anything.
                  //Its duty was moved to the onCompleted of the Otp fields
                  onPressed: (){},
                  buttonTitle: MealTripsOtherStrings.VERIFY_EMAIL,
                ),
                    
                Gap(40.h),
                Consumer(
                  builder: (_, ref, __) {
                    final timeRemaining = ref.watch(otpExpirationTimerProvider);
                    final timerData = timeRemaining.asData?.value;
                    final formattedTime = MealTripsHelperFunctions.formatCountDownTime(timerData);
                    return Text(
                      formattedTime,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: MealTripsColors.brandrange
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
                          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.RESEND_CODE));
                          ref.invalidate(otpExpirationTimerProvider);
                          final response = await ref.read(resendEmailVrfcnOTPProvider.notifier).resendVerificationCode(
                            email: userEmail,
                          );
                          if(!response.isSuccessful!){
                            showSuccessOrFailureNotification(response: response);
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
    );
  }
}