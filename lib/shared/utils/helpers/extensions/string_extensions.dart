
import '../../constants/strings/other_strings.dart';

extension StringExtensions on String{

  String get addStartingSlash => MealTripsOtherStrings.FW_SLASH_STRING + this;

  String get capitalize => this[0].toUpperCase() + substring(1).toLowerCase();


  
}