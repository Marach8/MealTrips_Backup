// ignore_for_file: constant_identifier_names

class MealTripsRequestUrlStrings{
  const MealTripsRequestUrlStrings._();

  static const String BASE_URL = 'https://api-staging.mealtrips.com/api';


  //////////////////////////////////
  ////////[ ENDPOINTS ]/////////////
  //////////////////////////////////


  
  static const REGISTER = '/register';
  static const LOGIN = '/login';
  static const VERIFY_EMAIL = '/verify-email';
  static const RESEND_EMAIL_VRFCTN_CODE = '/resend-verify-code';
  static const REQUEST_RESET_PSWRD = '/request-reset-password';
  static const VERIFY_RESET_PSWRD_CODE = '/verify-password-code';
  static const RESET_PASSWORD = '/reset-password-mobile';
}