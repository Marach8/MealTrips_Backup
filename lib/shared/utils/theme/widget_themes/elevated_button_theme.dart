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
      backgroundColor: MealTripsColors.darkGreenBgColor,
      //shadowColor: MealTripsColors.transparent,
      textStyle: TextStyle(
        fontFamily: MealTripsOtherStrings.aileron,
        fontSize: MealTripsFontSizes.size16,
        fontWeight: MealTripsFontWeights.bold
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))
    )
  );

  //darkTheme will be implemented here
}