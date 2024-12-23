import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsElevatedButtonTheme{
  const MealTripsElevatedButtonTheme._();

  static ElevatedButtonThemeData lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: MealTripsColors.white,
      padding: EdgeInsets.symmetric(vertical: 10.h),
      backgroundColor: MealTripsColors.brandGreen,
      textStyle: TextStyle(
        fontFamily: MealTripsOtherStrings.AILERON,
        fontSize: MealTripsFontSizes.size16,
        fontWeight: MealTripsFontWeights.bold
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))
    )
  );

  //darkTheme will be implemented here
}