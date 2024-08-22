import 'package:go_router/go_router.dart';
import 'package:mealtrips_vendor_v2/features/auth/presentation/views/check_your_email_view.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/route_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/helpers/extensions/string_extensions.dart';

import '../../../features/auth/presentation/views/change_password_view.dart';
import '../../../features/auth/presentation/views/enter_otp_view.dart';
import '../../../features/auth/presentation/views/forgot_password_view.dart';
import '../../../features/auth/presentation/views/password_reset_success_view.dart';
import '../../../features/auth/presentation/views/sign_in_view.dart';
import '../../../features/auth/presentation/views/verify_location_view.dart';
import '../../../features/onboarding/presentation/views/onboarding_screen.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: MealTripsRouteStrings.signIn.addStartingSlash,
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
