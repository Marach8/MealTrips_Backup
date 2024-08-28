import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEnterOTPScreen extends StatelessWidget {
  const MealTripsEnterOTPScreen({super.key});

  @override
  Widget build(BuildContext context,) {

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
          text: MealTripsOtherStrings.FORGOT_PSWRD,
        ),
        
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  MealTripsOtherStrings.ENTER_CODE,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  MealTripsOtherStrings.CHECK_UR_EMAIL_FOR_CODE,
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
                    context.pushNamed(MealTripsRouteStrings.CHANGE_PSWRD);
                  },
                  buttonTitle: MealTripsOtherStrings.VERIFY_EMAIL,
                ),
        
                Gap(40.h),
                Consumer(
                  builder: (_, ref, __) {
                    final timeRemaining = ref.watch(otpExpirationTimerProvider);
                    final timerData = timeRemaining.asData?.value.toString() ?? MealTripsOtherStrings.EMPTY_STRING;
                    return Text(
                      MealTripsOtherStrings.TIMER_INITIAL + timerData.padLeft(2, MealTripsOtherStrings.ZERO_STRING),
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: MealTripsColors.selectedIndicatorColor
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