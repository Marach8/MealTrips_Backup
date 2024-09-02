import 'package:flutter/material.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/colors.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/fontsizes.dart';
import '../../constants/fontweights.dart';


class MealTripsTextTheme{
  const MealTripsTextTheme._();

  static TextTheme lightTextTheme = TextTheme( 
    displayLarge: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size36,
      fontWeight: MealTripsFontWeights.black,
      overflow: TextOverflow.ellipsis,
    ),
 
    displayMedium: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size34,
      fontWeight: MealTripsFontWeights.bold,
      overflow: TextOverflow.ellipsis,
    ),
    
    displaySmall: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size32,
      fontWeight: MealTripsFontWeights.black,
      overflow: TextOverflow.ellipsis,
    ),

    headlineLarge: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size30,
      fontWeight: MealTripsFontWeights.bold,
      overflow: TextOverflow.ellipsis,
    ),

    headlineMedium: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size28,
      fontWeight: MealTripsFontWeights.black,
      overflow: TextOverflow.ellipsis,
    ),

    headlineSmall: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size26,
      fontWeight: MealTripsFontWeights.regular,
      overflow: TextOverflow.ellipsis,
    ),

    titleLarge: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size24,
      fontWeight: MealTripsFontWeights.regular,
      overflow: TextOverflow.ellipsis,
    ),

    titleMedium: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size22,
      fontWeight: MealTripsFontWeights.regular,
      overflow: TextOverflow.ellipsis,
    ),

    titleSmall: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size20,
      fontWeight: MealTripsFontWeights.regular,
      overflow: TextOverflow.ellipsis,
    ),

    bodyLarge: TextStyle(
      color: MealTripsColors.white,
      fontSize: MealTripsFontSizes.size16,
      fontWeight: MealTripsFontWeights.bold,
      overflow: TextOverflow.ellipsis,
    ),
    
    bodyMedium : TextStyle(
      color: MealTripsColors.lightBlack,
      fontSize: MealTripsFontSizes.size16,
      fontWeight: MealTripsFontWeights.regular,
      overflow: TextOverflow.ellipsis,
    ), 

    bodySmall : TextStyle(
      color: MealTripsColors.lightBlack,
      fontSize: MealTripsFontSizes.size14,
      fontWeight: MealTripsFontWeights.regular,
      overflow: TextOverflow.ellipsis,
    ), 

    labelLarge: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size12,
      fontWeight: MealTripsFontWeights.bold,
      overflow: TextOverflow.ellipsis,
    ),
    
    labelMedium: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size10,
      fontWeight: MealTripsFontWeights.regular,
      overflow: TextOverflow.ellipsis,
    ),

    labelSmall: TextStyle(
      color: MealTripsColors.brandBlack,
      fontSize: MealTripsFontSizes.size8,
      fontWeight: MealTripsFontWeights.semiBold,
      overflow: TextOverflow.ellipsis,
    ),
  );


  //implement darkTextTheme here
}