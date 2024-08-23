import 'package:mealtrips_vendor_v2/main_export.dart';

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