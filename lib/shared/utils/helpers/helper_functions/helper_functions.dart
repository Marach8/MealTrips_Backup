import 'package:flutter/material.dart';

class MealTripsHelperFunctions{
  const MealTripsHelperFunctions._();

  static double getScreenWidth (BuildContext context)
    => MediaQuery.of(context).size.width;

  static double getScreenHeight (BuildContext context)
    => MediaQuery.of(context).size.height;


  static void hideAnyMountedSnackbar(BuildContext context)
    => ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();

  
  static void hideAnyMountedMaterialBanner(BuildContext context)
    => ScaffoldMessenger.maybeOf(context)?.hideCurrentMaterialBanner();
}