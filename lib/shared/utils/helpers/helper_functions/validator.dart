import 'package:mealtrips_vendor_v2/global_export.dart';


class Validator{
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


  bool passwordEqualsConfirmPassword(
    String password,
    String confirmPassword
  ) => password.isNotEmpty && confirmPassword.isNotEmpty && password == confirmPassword;


  // String? validateOTP({
  //   required BuildContext context,
  //   required String userOTPInput,
  //   required String correctOTP
  // }){
  //   if(userOTPInput != correctOTP){
  //     return MealTripsOtherStrings.incorrectCode;
  //   }
  //   MealTripsHelperFunctions.setTheValueOfAProvider(
  //     context: context, 
  //     value: true,
  //     duration: 0,
  //     //The naming of this provider is just for identification
  //     //of the family memeber only.
  //     provider: globalBooleanProvider(MealTripsOtherStrings.incorrectCode)
  //   );
  //   return null;
  // }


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
