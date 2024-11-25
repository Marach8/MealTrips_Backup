import 'package:mealtrips_vendor_v2/global_export.dart';

extension StringExtensions on String{

  String get addStartingSlash => MealTripsOtherStrings.FW_SLASH_STRING + this;

  String get capitalize => isEmpty ? this : this[0].toUpperCase() + substring(1).toLowerCase();

  // String returnTypeOfTxn(){
  //   final foo = replaceFirst(from, to)
  // }
}