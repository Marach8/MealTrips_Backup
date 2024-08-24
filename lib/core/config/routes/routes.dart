import 'package:mealtrips_vendor_v2/main_export.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: MealTripsRouteStrings.onboarding.addStartingSlash,
  routes: [

    //ONBOARDING
    GoRoute(
      name: MealTripsRouteStrings.onboarding,
      path: MealTripsRouteStrings.onboarding.addStartingSlash,
      builder: (_, __) => const MealTripsOnboardingScreen()
    ),

    //AUTHENTICATION
    GoRoute(
      name: MealTripsRouteStrings.signIn,
      path: MealTripsRouteStrings.signIn.addStartingSlash,
      builder: (_, __) => const MealTripsSignInScreen(),
      routes: [
        // GoRoute(
        //   name: MealTripsRouteStrings.signIn,
        //   path: MealTripsRouteStrings.signIn,
        //   builder: (_, __) => const MealTripsSignInScreen()
        // ),
        GoRoute(
          name: MealTripsRouteStrings.forgotPswrd,
          path: MealTripsRouteStrings.forgotPswrd,
          builder: (_, __) => const MealTripsForgotPasswordScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.checkYourEmail,
          path: MealTripsRouteStrings.checkYourEmail,
          builder: (_, __) => const MealTripsCheckYourEmailScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.enterOtp,
          path: MealTripsRouteStrings.enterOtp,
          builder: (_, __) => const MealTripsEnterOTPScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.changePswrd,
          path: MealTripsRouteStrings.changePswrd,
          builder: (_, __) => const MealTripsChangePasswordScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.resetPswrdSuccess,
          path: MealTripsRouteStrings.resetPswrdSuccess,
          builder: (_, __) => const PasswordResetSuccessScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.verifyLocation,
          path: MealTripsRouteStrings.verifyLocation,
          builder: (_, __) => const MealTripsVerifyLocationScreen()
        ),
      ]
    ),
  ]
);
