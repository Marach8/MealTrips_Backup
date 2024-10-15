import 'package:mealtrips_vendor_v2/global_export.dart';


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


  String? validateExpiryDate(String input){
    final RegExp regex = RegExp(r'^\d{4}-(0[1-9]|1[0-2])-(0[1-9]|[12]\d|3[01])\s([01]\d|2[0-3]):([0-5]\d):([0-5]\d)$');
    if(regex.hasMatch(input)){
      return null;
    }
    else{
      return MealTripsOtherStrings.INCORRECT_DATE;
    }
  }


  String? validateInteger(String? text){
    final result = int.tryParse(text ?? MealTripsOtherStrings.EMPTY_STRING);
    if(text?.isEmpty ?? true){
      return MealTripsOtherStrings.EMPTY_FIELD;
    }
    else if(result == null){
      return MealTripsOtherStrings.ONLY_NUMBERS;
    }
    return null;
  }



  String? validateBankAcctNo(String? text){
    final result = int.tryParse(text ?? MealTripsOtherStrings.EMPTY_STRING);
    if(text?.isEmpty ?? true){
      return MealTripsOtherStrings.EMPTY_FIELD;
    }
    else if(text != null && text.length != 10){
      return MealTripsOtherStrings.INPUT_A_VALID_ACCT_NO;
    }
    else if(result == null){
      return MealTripsOtherStrings.ONLY_NUMBERS;
    }
    return null;
  }


  String? validatePrice(String? text){
    final result = int.tryParse(text ?? MealTripsOtherStrings.EMPTY_STRING);
    if(text?.isEmpty ?? true){
      return MealTripsOtherStrings.EMPTY_FIELD;
    }
    else if(result == 0 || text?.characters.first == MealTripsOtherStrings.ZERO_STRING){
      return MealTripsOtherStrings.INPUT_A_VALID_PRICE;
    }
    else if(result == null){
      return MealTripsOtherStrings.ONLY_NUMBERS;
    }
    return null;
  }


  String? validatePrepTime(String? text){
    final result = int.tryParse(text ?? MealTripsOtherStrings.EMPTY_STRING);
    if(text?.isEmpty ?? true){
      return MealTripsOtherStrings.EMPTY_FIELD;
    }
    else if(result == 0 || (result != null && result > 60)){
      return MealTripsOtherStrings.BETWEEN1TO60;
    }
    else if(result == null){
      return MealTripsOtherStrings.ONLY_NUMBERS;
    }
    return null;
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
