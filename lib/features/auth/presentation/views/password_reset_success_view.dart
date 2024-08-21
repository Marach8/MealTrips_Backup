import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/colors.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/image_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/route_strings.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/annotated_region_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/elevated_button_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/image_loader_widget.dart';
import '../../../../shared/utils/constants/strings/other_strings.dart';

class PasswordResetSuccessScreen extends StatelessWidget {
  const PasswordResetSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      brightness: Brightness.light,
      bgColor: MealTripsColors.darkGreenBgColor,
      child: Scaffold(
        backgroundColor: MealTripsColors.darkGreenBgColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const MealTripsImageLoaderWidget(
                    imagePath: MealTripsImageStrings.checkInsideCircleIcon,
                  ),
                  Gap(40.h),
                  Text(
                    MealTripsOtherStrings.pswrdResetSuccess,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                  Gap(10.h),
                  Text(
                    textAlign: TextAlign.center,
                    maxLines: 5,
                    MealTripsOtherStrings.youHaveResetYourPswrd,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                  
                  Gap(70.h),
                  MealTripsElevatedButtonWidget(
                    padding: EdgeInsets.zero,
                    onPressed: (){
                      context.goNamed(MealTripsRouteStrings.signIn);
                    },
                    buttonBgColor: MealTripsColors.white,
                    buttonFgColor: MealTripsColors.darkGreenBgColor,
                    buttonTitle: MealTripsOtherStrings.login,
                  )
                ],
              ),
            ),
          )
        ),
      ),
    );
  }
}