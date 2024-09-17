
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
      backgroundColor: MealTripsColors.transparent,
      foregroundColor: MealTripsColors.brandBlack,
      padding: const EdgeInsets.symmetric(vertical: 10),
      side:  BorderSide(
        width: 0.4,
        color: MealTripsColors.lightBlack
      ),
      textStyle: TextStyle(
        fontFamily: MealTripsOtherStrings.AILERON,
        fontSize: MealTripsFontSizes.size16,
        fontWeight: MealTripsFontWeights.bold
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
        side: BorderSide(color: MealTripsColors.white)
      )
    )
  );

  //Implement for dark Theme here
}