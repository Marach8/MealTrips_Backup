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
      fontSize: MealTripsFontSizes.size18,
      fontWeight: MealTripsFontWeights.black,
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
      color: MealTripsColors.lightBlack1,
      fontSize: MealTripsFontSizes.size16,
      fontWeight: MealTripsFontWeights.regular,
      overflow: TextOverflow.ellipsis,
    ), 

    bodySmall : TextStyle(
      color: MealTripsColors.textDark,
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
      color: MealTripsColors.darkGrey,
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


extension TextStyleExtension on BuildContext {
  TextStyle get displayLarge => Theme.of(this).textTheme.displayLarge!;
  TextStyle get displayMedium => Theme.of(this).textTheme.displayMedium!;
  TextStyle get displaySmall => Theme.of(this).textTheme.displaySmall!;
  TextStyle get headlineLarge => Theme.of(this).textTheme.headlineLarge!;
  TextStyle get headlineMedium => Theme.of(this).textTheme.headlineMedium!;
  TextStyle get headlineSmall => Theme.of(this).textTheme.headlineSmall!;
  TextStyle get titleLarge => Theme.of(this).textTheme.titleLarge!;
  TextStyle get titleMedium => Theme.of(this).textTheme.titleMedium!;
  TextStyle get titleSmall => Theme.of(this).textTheme.titleSmall!;
  TextStyle get bodyLarge => Theme.of(this).textTheme.bodyLarge!;
  TextStyle get bodyMedium => Theme.of(this).textTheme.bodyMedium!;
  TextStyle get bodySmall => Theme.of(this).textTheme.bodySmall!;
  TextStyle get labelLarge => Theme.of(this).textTheme.labelLarge!;
  TextStyle get labelMedium => Theme.of(this).textTheme.labelMedium!;
  TextStyle get labelSmall => Theme.of(this).textTheme.labelSmall!;
}