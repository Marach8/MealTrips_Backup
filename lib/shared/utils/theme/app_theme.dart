import 'theme_exports.dart';

class MealTripsThemeData{
  const MealTripsThemeData._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: MealTripsOtherStrings.aileron,
    brightness: Brightness.light,
    scaffoldBackgroundColor: MealTripsColors.white,
    textTheme: MealTripsTextTheme.lightTextTheme,
    iconTheme: MealTripsIconTheme.lightIconTheme,
    elevatedButtonTheme: MealTripsElevatedButtonTheme.lightElevatedButtonTheme,
    appBarTheme: MealTripsAppBarTheme.lightAppBarTheme,
    bottomSheetTheme: MealTripsBottomSheetTheme.lightBottomSheetTheme,
    outlinedButtonTheme: MealTripsOutlinedButtonTheme.lightOutlinedButtonTheme,
  );


  //darkTheme will be added here when the need arises
}
