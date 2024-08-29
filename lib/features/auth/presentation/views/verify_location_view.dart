import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsVerifyLocationScreen extends StatelessWidget {
  const MealTripsVerifyLocationScreen({super.key});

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
                    imagePath: MealTripsImageStrings.LOCATION_ICON,
                  ),
                  Gap(40.h),
                  Text(
                    MealTripsOtherStrings.VERIFY_UR_LOCATION,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                  Gap(10.h),
                  Text(
                    textAlign: TextAlign.center,
                    maxLines: 5,
                    MealTripsOtherStrings.WE_OPERATE_IN_BENUE,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                  
                  Gap(70.h),
                  MealTripsElevatedButtonWidget(
                    padding: EdgeInsets.zero,
                    onPressed: (){
                      context.goNamed(MealTripsRouteStrings.SIGN_UP);
                    },
                    buttonBgColor: MealTripsColors.white,
                    buttonFgColor: MealTripsColors.darkGreenBgColor,
                    buttonTitle: MealTripsOtherStrings.YES_I_LIVE_IN_BENUE,
                  ),
                  Gap(20.h),
                  GestureDetector(
                    onTap: (){},
                    child: Text(
                      textAlign: TextAlign.center,
                      MealTripsOtherStrings.CONTINUE_AS_GUEST,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: MealTripsColors.white
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ),
      ),
    );
  }
}