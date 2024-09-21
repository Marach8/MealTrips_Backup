// ignore_for_file: constant_identifier_names

class MealTripsRequestUrlStrings{
  const MealTripsRequestUrlStrings._();

  static const String BASE_URL = 'https://api-staging.mealtrips.com/api';


  //////////////////////////////////
  ////////[ ENDPOINTS ]/////////////
  //////////////////////////////////

  static const CLOUDINARY_URL = 'https://api.cloudinary.com/v1_1/mealtrips/upload';
  
  static const REGISTER = '/register';
  static const LOGIN = '/login';
  static const VERIFY_EMAIL = '/verify-email';
  static const RESEND_EMAIL_VRFCTN_CODE = '/resend-verify-code';
  static const REQUEST_RESET_PSWRD = '/request-reset-password';
  static const VERIFY_RESET_PSWRD_CODE = '/verify-password-code';
  static const RESET_PASSWORD = '/reset-password-mobile';
  static const GOOGLE_AUTH = '/login/mobile';
  static const ALL_COUNTRIES = '/countries/all';
  static const STATES_IN_NIGERIA = '/states/';
  static const LGAS_IN_A_STATE = '/lgas/';
  static const BANKS = '/banks';
  static const COMPLETE_VENDOR_PROFILE = '/account/profile/vendor/complete';
  static const CREATE_MEAL = '/account/meal';
  static const PRODUCT_CATEGORIES = '/account/categories/my-active-categories';
  static const ADD_PRODUCT = '/account/products';
  static const TOPPINGS = '/account/meal-toppings';
  static const GET_ALL_ORDERS = '/account/orders/vendor';
  static const GET_A_SINGLE_ORDER = '/account/orders/vendor/';
  static const ACCEPT_ORDER = '/account/order/accept/';
  static const REJECT_ORDER = '/account/order/reject/';
  static const GET_WALLET_BALANCE = '/account/wallet';
}