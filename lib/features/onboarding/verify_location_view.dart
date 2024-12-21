import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsVerifyLocationScreen extends StatefulWidget {
  const MealTripsVerifyLocationScreen({super.key});

  @override
  State<MealTripsVerifyLocationScreen> createState() => _MealTripsVerifyLocationScreenState();
}

class _MealTripsVerifyLocationScreenState extends State<MealTripsVerifyLocationScreen> {
  @override
  void initState(){    
    super.initState();
    FlutterNativeSplash.remove();
  }
  
  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      brightness: Brightness.light,
      bgColor: MealTripsColors.brandPurple,
      child: Scaffold(
        backgroundColor: MealTripsColors.vendorSideBgColor,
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
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: MealTripsColors.secondaryWhite
                    ),
                  ),
                  Gap(10.h),
                  Text(
                    textAlign: TextAlign.center, maxLines: 5,
                    MealTripsOtherStrings.WE_OPERATE_IN_BENUE,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: MealTripsColors.secondaryWhite,
                      fontWeight: MealTripsFontWeights.bold
                    ),
                  )
                ],
              ),
            ),
          )
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
          child: MealTripsElevatedButtonWidget(
            onPressed: () => context.goNamed(MealTripsRoutes.ONBOARDING),
            buttonBgColor: MealTripsColors.white,
            buttonFgColor: MealTripsColors.vendorSideBgColor,
            buttonTitle: MealTripsOtherStrings.CONTINUE
          ),
        ),
      ),
    );
  }
}