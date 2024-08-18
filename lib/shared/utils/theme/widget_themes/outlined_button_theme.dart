
import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/fontsizes.dart';
import '../../constants/fontweights.dart';
import '../../constants/strings/other_strings.dart';

class MealTripsOutlinedButtonTheme{
  const MealTripsOutlinedButtonTheme._();

  static OutlinedButtonThemeData lightOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      backgroundColor: MealTripsColors.white,
      foregroundColor: MealTripsColors.brandBlack,
      //shadowColor: MealTripsColors.transparent,
      side:  BorderSide(
        width: 0.4,
        color: MealTripsColors.lightBlack
      ),
      textStyle: TextStyle(
        fontFamily: MealTripsOtherStrings.aileron,
        fontSize: MealTripsFontSizes.size16,
        fontWeight: MealTripsFontWeights.bold
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6),)
    )
  );

  //Implement for dark Theme here
}