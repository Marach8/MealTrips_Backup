import 'package:flutter/material.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';
import '../constants/colors.dart';
import 'widget_themes/elevated_button_theme.dart';
import 'widget_themes/text_theme.dart';


class MealTripsThemeData{
  const MealTripsThemeData._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    // colorScheme: ColorScheme.fromSwatch().copyWith(
    //   //primary: MealTripsColors.brandBlueColor,
    //   brightness: Brightness.dark
    //   //secondary: ChariotColors.deepOrange
    // ),
    fontFamily: MealTripsOtherStrings.aileron,
    brightness: Brightness.light,
    scaffoldBackgroundColor: MealTripsColors.white,
    // popupMenuTheme: MealTripsPopupMenuTheme.darkPopupMenuTheme,
    // // listTileTheme: MealTripsListTileTheme.darkListTileTheme,
    textTheme: MealTripsTextTheme.lightTextTheme,
    elevatedButtonTheme: MealTripsElevatedButtonTheme.lightElevatedButtonTheme,
    // // textButtonTheme: MealTripsTextButtonTheme.darkTextButtonTheme,
    // appBarTheme: MealTripsAppBarTheme.darkAppBarTheme,
    // // iconTheme: MealTripsIconTheme.darkIconTheme,
    // bottomSheetTheme: MealTripsBottomSheetTheme.darkBottomSheetTheme,
    // checkboxTheme: MealTripsCheckBoxTheme.darkCheckBoxTheme,
    // inputDecorationTheme: MealTripsInputDecorationTheme.darkInputDecorationTheme,
    // outlinedButtonTheme: MealTripsOutlinedButtonTheme.darkOutlinedButtonTheme,
    // // datePickerTheme: MealTripsDatePickerTheme.darkDatePickerTheme
  );


  //darkTheme will be added here when the need arises
}
