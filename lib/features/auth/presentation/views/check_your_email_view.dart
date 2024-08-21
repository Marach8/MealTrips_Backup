import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/colors.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/fontweights.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/image_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/route_strings.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/animated_crossfade_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/annotated_region_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/elevated_button_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/image_loader_widget.dart';
import '../../../../shared/global_providers.dart';
import '../../../../shared/other_providers.dart/otp_timer_provider.dart';
import '../widgets/app_bar_with_text_and_back_arrow_widget.dart';
import 'dart:developer' as marach show log;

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
                      context.pushNamed(MealTripsRouteStrings.changePswrd);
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
                      marach.log(showResendBttn.toString());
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