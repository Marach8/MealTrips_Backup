import 'package:mealtrips_vendor_v2/main_export.dart';

class MealTripsEnterOTPScreen extends StatelessWidget {
  const MealTripsEnterOTPScreen({super.key});

  @override
  Widget build(BuildContext context,) {

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
          text: MealTripsOtherStrings.forgotPaswrd,
        ),
        
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  MealTripsOtherStrings.enterCode,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  MealTripsOtherStrings.checkYourEmailForCode,
                  maxLines: 10,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Gap(40.h),
                const MealTripsOTPFieldsWidget(),
                Gap(200.h),
                MealTripsElevatedButtonWidget(
                  padding: EdgeInsets.zero,
                  onPressed: (){
                    context.pushNamed(MealTripsRouteStrings.changePswrd);
                  },
                  buttonTitle: MealTripsOtherStrings.verifyEmail,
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
    );
  }
}