import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/fontsizes.dart';
import '../../constants/fontweights.dart';
import '../../constants/strings/other_strings.dart';


class MealTripsElevatedButtonTheme{
  const MealTripsElevatedButtonTheme._();

  static ElevatedButtonThemeData lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: MealTripsColors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      backgroundColor: MealTripsColors.darkGreenBgColor,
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