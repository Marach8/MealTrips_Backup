import 'package:mealtrips_vendor_v2/global_export.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: MealTripsRouteStrings.SIGN_UP.addStartingSlash,
  routes: [

    //ONBOARDING
    GoRoute(
      name: MealTripsRouteStrings.ONBOARDING,
      path: MealTripsRouteStrings.ONBOARDING.addStartingSlash,
      builder: (_, __) => const MealTripsOnboardingScreen()
    ),

    //AUTHENTICATION
    GoRoute(
      name: MealTripsRouteStrings.SIGN_UP,
      path: MealTripsRouteStrings.SIGN_UP.addStartingSlash,
      builder: (_, __) => const MealTripsSignUpScreen(),
      routes: [
        GoRoute(
          name: MealTripsRouteStrings.SIGN_IN,
          path: MealTripsRouteStrings.SIGN_IN,
          builder: (_, __) => const MealTripsSignInScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.FORGOT_PSWRD,
          path: MealTripsRouteStrings.FORGOT_PSWRD,
          builder: (_, __) => const MealTripsForgotPasswordScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.CHECK_UR_MAIL,
          path: MealTripsRouteStrings.CHECK_UR_MAIL,
          builder: (_, state){
            final userEmail = state.extra as String;
            return MealTripsCheckYourEmailScreen(userEmail: userEmail,);
          }
        ),
        GoRoute(
          name: MealTripsRouteStrings.ENTER_OTP,
          path: MealTripsRouteStrings.ENTER_OTP,
          builder: (_, state) {
            final params = state.extra as List;
            final isVerifyingNewUser = params.first as bool;
            final userEmail = params.last as String;
            return MealTripsEnterOTPScreen(
              isVerifyingNewUser: isVerifyingNewUser,
              userEmail: userEmail
            );
          }
        ),
        GoRoute(
          name: MealTripsRouteStrings.CHANGE_PSWRD,
          path: MealTripsRouteStrings.CHANGE_PSWRD,
          builder: (_, state){
            final params = state.extra as List;
            final userEmail = params.first as String;
            final code = params.last as String;
            return MealTripsChangePasswordScreen(
              userEmail: userEmail,
              code: code,
            );
          }
        ),
        GoRoute(
          name: MealTripsRouteStrings.RESET_PSWRD_SUCCESS,
          path: MealTripsRouteStrings.RESET_PSWRD_SUCCESS,
          builder: (_, __) => const PasswordResetSuccessScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.VERIFY_LOCATION,
          path: MealTripsRouteStrings.VERIFY_LOCATION,
          builder: (_, __) => const MealTripsVerifyLocationScreen()
        ),
      ]
    ),

    //MAIN APPLICATION
    GoRoute(
      name: MealTripsRouteStrings.HOME,
      path: MealTripsRouteStrings.HOME.addStartingSlash,
      builder: (_, __) => const MealTripsHomeScreen()
    ),
  ]
);
