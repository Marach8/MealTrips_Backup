import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEnterOTPScreen extends ConsumerStatefulWidget {
  final bool isVerifyingNewVendor;
  final String vendorEmail;
  const MealTripsEnterOTPScreen({
    super.key,
    required this.isVerifyingNewVendor,
    required this.vendorEmail
  });

  @override
  ConsumerState<MealTripsEnterOTPScreen> createState() => _MealTripsEnterOTPScreenState();
}

class _MealTripsEnterOTPScreenState extends ConsumerState<MealTripsEnterOTPScreen> {

  @override 
  void initState(){
    super.initState();
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(context) {

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: MealTripsAppBarWithBackArrowAndTextOnly(
          text: widget.isVerifyingNewVendor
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
                userEmail: widget.vendorEmail,
                isVerifyingNewUser: widget.isVerifyingNewVendor, 
                ref: ref
              ),
              
              Gap(200.h),
              Consumer(
                builder: (_, ref, __) {
                  final isLoading1 = ref.watch(emailVerificationProvider) is AsyncLoading;
                  final isLoading2 = ref.watch(forgotPasswordProvider) is AsyncLoading;

                  return MealTripsElevatedButtonWidget(
                    showLoading: isLoading1 || isLoading2,
                    //This onpressed does not do anything.
                    //Its duty was moved to the onCompleted of the Otp fields
                    onPressed: (){},
                    buttonTitle: MealTripsOtherStrings.VERIFY_EMAIL,
                  );
                }
              ),
                  
              Gap(60.h),
              Consumer(
                builder: (_, ref, __) {
                  final isLoading = ref.watch(resendEmailVrfcnOTPProvider) is AsyncLoading;
                  final showResendBttn = ref.watch(globalBooleanProvider(MealTripsOtherStrings.RESEND_CODE)) ?? false;

                  int index = 0;
                  
                  if(isLoading){index = 1;}
                  else if(showResendBttn){index = 2;}
                  else{index = 3;}

                  return MealTripsMultipleWidgetsAnimatedSwitcher(
                    child: index == 1 ? MealTripsLoadingIndicatorWidget(
                      size: 15, color: MealTripsColors.brandPurple
                    ) : index == 2 ? GestureDetector(
                      onTap: () async{                        
                        final response = await ref.read(resendEmailVrfcnOTPProvider.notifier).resendVerificationCode(
                          email: widget.vendorEmail,
                        );
                        showSuccessOrFailureNotification(response: response);
                        if(response.isSuccessful!){
                          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.RESEND_CODE));
                          ref.invalidate(otpExpirationTimerProvider);
                        }
                      },
                      child: Text(
                        MealTripsOtherStrings.RESEND_CODE,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.black,
                          fontWeight: MealTripsFontWeights.bold
                        ),
                      ),
                    ) : Consumer(
                      builder: (_, sRef, __){
                        final timeRemaining = sRef.watch(otpExpirationTimerProvider);
                        final timerData = timeRemaining.asData?.value;
                        final formattedTime = MealTripsHelperFunctions.formatCountDownTime(timerData);

                        return Text(
                          formattedTime,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: MealTripsColors.brandrange
                          ),
                        );
                      },
                    )
                  );
                }
              ),
            ],
          ),
        ),
      ),
    );
  }
}