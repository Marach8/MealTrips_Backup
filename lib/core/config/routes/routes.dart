import 'package:go_router/go_router.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/route_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/helpers/extensions/string_extensions.dart';

import '../../../features/auth/presentation/views/forgot_password_view.dart';
import '../../../features/auth/presentation/views/sign_in_view.dart';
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
          name: MealTripsRouteStrings.forgotPassword,
          path: MealTripsRouteStrings.forgotPassword,
          builder: (_, __) => const MealTripsForgotPasswordScreen()
        ),
      ]
    ),
  ]
);
