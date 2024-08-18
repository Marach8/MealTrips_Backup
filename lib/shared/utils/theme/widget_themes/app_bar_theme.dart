import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class MealTripsAppBarTheme{
  const MealTripsAppBarTheme._();

  static AppBarTheme lightAppBarTheme = AppBarTheme(
    elevation: 0,
    scrolledUnderElevation: 0,
    backgroundColor: MealTripsColors.white,
    foregroundColor: MealTripsColors.brandBlack,
    titleTextStyle: const TextStyle(
      // fontFamily: MealTripsOtherStrings.inter,
      // fontSize: MealTripsFontSizes.size20,
      // fontWeight: MealTripsFontWeights.bold,
    )
  );


  //lightTheme will be implemented here
}
