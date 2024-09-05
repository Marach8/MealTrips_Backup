import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/shared_export.dart';


class Validator{
  Validator._sharedInstance();
  static final Validator _shared  = Validator._sharedInstance();
  factory Validator() => _shared;

  bool passwordIsStrong(String password){
    RegExp regexExpression = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%^&*()_+\-=\[\]{};:\'"\\|,.<>/?]).{8,}");
    return password.length > 3 && regexExpression.hasMatch(password);
  }

  bool emailIsValid(String email){
    RegExp regexExpression = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return regexExpression.hasMatch(email);
  }

  bool numberIsValid(String phoneNumber){
    final splittedString = phoneNumber.split(MealTripsOtherStrings.EMPTY_STRING);
    return splittedString.first != MealTripsOtherStrings.ZERO_STRING &&
      splittedString.every((element) => MealTripsOtherStrings.NUMBER_DIGITS.contains(element));
  }


  bool validateTime(String time){
    final RegExp regex = RegExp(r'^(0[1-9]|1[0-2]):[0-5][0-9] [AP]M$');
    return regex.hasMatch(time);
  }


  bool passwordEqualsConfirmPassword(
    String password,
    String confirmPassword
  ) => password.isNotEmpty && confirmPassword.isNotEmpty && password == confirmPassword;


  String? validateField({
    required String? textString,
    bool? specialEmailCheck,
    bool? specialPasswordCheck,
    bool? specialNumberCheck
  }){
    if(textString == null || textString.isEmpty){
      return MealTripsOtherStrings.EMPTY_FIELD;
    }

    else if(specialEmailCheck != null && !emailIsValid(textString)){
      return MealTripsOtherStrings.INVALID_EMAIL;
    }

    else if(specialPasswordCheck != null && !passwordIsStrong(textString)){
      return MealTripsOtherStrings.WEAK_PSWRD;
    }

    else if(specialNumberCheck != null && !numberIsValid(textString)){
      return MealTripsOtherStrings.INVALID_NUMBER;
    }

    else{
      return null;
    }
  }

}
