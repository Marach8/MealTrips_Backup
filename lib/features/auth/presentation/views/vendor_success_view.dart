import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripVendorSuccessScreen extends StatelessWidget {
  final String title, subtitle,
  buttonTitle, nextRoute;
  const MealTripVendorSuccessScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.nextRoute,
    required this.buttonTitle
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      brightness: Brightness.light,
      bgColor: MealTripsColors.vendorSideBgColor,
      child: Scaffold(
        backgroundColor: MealTripsColors.vendorSideBgColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const MealTripsImageLoaderWidget(
                    imagePath: MealTripsImageStrings.CUTLERY_ICON,
                  ),
                  Gap(40.h),
                  Text(
                    maxLines: 3,
                    title,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                  Gap(10.h),
                  Text(
                    textAlign: TextAlign.center,
                    maxLines: 5,
                    subtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                  
                  Gap(120.h),
                  MealTripsElevatedButtonWidget(
                    padding: EdgeInsets.zero,
                    onPressed: () => context.pushNamed(nextRoute),
                    buttonBgColor: MealTripsColors.white,
                    buttonFgColor: MealTripsColors.vendorSideBgColor,
                    buttonTitle: buttonTitle,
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