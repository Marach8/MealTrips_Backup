import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOnboardingScreen extends StatelessWidget {
  const MealTripsOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.ONBOARDING_RECT),
                    Gap(40.h),
                    Text.rich(
                      maxLines: 3,
                      TextSpan(
                        children: [
                          TextSpan(
                            text: MealTripsOtherStrings.BECOME_A_VERIFIED,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: MealTripsColors.darkGreenBgColor
                            )
                          ),
                          TextSpan(
                            text: MealTripsOtherStrings.MEALTRIPS,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: MealTripsColors.brandOrange
                            )
                          ),
                          TextSpan(
                            text: MealTripsOtherStrings.VENDOR.toLowerCase(),
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: MealTripsColors.darkGreenBgColor
                            )
                          )
                        ]
                      )
                    ),

                    Gap(30.h),

                    ...onboardingMenu.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: [
                            const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.ROUND_CHECK),
                            const Gap(10),
                            Expanded(
                              child: Text(
                                item,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: MealTripsColors.onboardMenuColor
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ),
                    Gap(70.h),
                    MealTripsElevatedButtonWidget(
                      padding: EdgeInsets.zero,
                      onPressed: () => context.pushNamed(MealTripsRouteStrings.SIGN_UP),
                      buttonBgColor: MealTripsColors.darkGreenBgColor,
                      buttonFgColor: MealTripsColors.white,
                      buttonTitle: MealTripsOtherStrings.BECOME_A_VENDOR
                    ),
                    Gap(10.h),
                    MealTripsOutlinedButtonWidget(
                      padding: EdgeInsets.zero,
                      borderColor: MealTripsColors.darkGreenBgColor,
                      onPressed: () => context.pushNamed(MealTripsRouteStrings.SIGN_IN),
                      buttonFgColor: MealTripsColors.darkGreenBgColor,
                      buttonTitle: MealTripsOtherStrings.LOGIN,
                    )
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
