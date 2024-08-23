import 'package:mealtrips_vendor_v2/main_export.dart';

class MealTripsCheckYourEmailScreen extends StatelessWidget {
  const MealTripsCheckYourEmailScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
          text: MealTripsOtherStrings.forgotPaswrd,
        ),
        
        body: Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const MealTripsImageLoaderWidget(
                    imagePath: MealTripsImageStrings.checkEmailIcon,
                  ),
                  Gap(60.h),
                  Text(
                    MealTripsOtherStrings.checkYourMail,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    MealTripsOtherStrings.enterEmailForResetInstructions,
                    maxLines: 10,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Gap(40.h),
                  MealTripsElevatedButtonWidget(
                    padding: EdgeInsets.zero,
                    onPressed: (){
                      context.pushNamed(MealTripsRouteStrings.enterOtp);
                    },
                    buttonTitle: MealTripsOtherStrings.enterCode,
                  ),

                  Gap(40.h),
                  Consumer(
                    builder: (_, ref, __) {
                      final timeRemaining = ref.watch(otpExpirationTimerProvider);
                      final timerData = timeRemaining.asData?.value.toString() ?? MealTripsOtherStrings.emptyString;
                      return Text(
                        MealTripsOtherStrings.timerInitial + timerData.padLeft(2, MealTripsOtherStrings.zero),
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: MealTripsColors.selectedIndicatorColor
                        ),
                      );
                    }
                  ),

                  Gap(20.h),
                  Consumer(
                    builder: (_, ref, __) {
                      final showResendBttn = ref.watch(globalBooleanProvider(MealTripsOtherStrings.resendCode)) ?? false;
                      return MealTripsAnimatedCrossFadeWidget(
                        condition: showResendBttn,
                        secondChild: const SizedBox.shrink(),
                        firstChild: GestureDetector(
                          child: Text(
                            MealTripsOtherStrings.resendCode,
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
    );
  }
}