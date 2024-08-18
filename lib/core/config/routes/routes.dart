import 'package:go_router/go_router.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/route_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/helpers/extensions/string_extensions.dart';

import '../../../features/auth/presentation/views/sign_in_view.dart';
import '../../../features/auth/presentation/views/sign_up_view.dart';
import '../../../features/onboarding/presentation/views/onboarding_screen.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: MealTripsRouteStrings.signUp.addStartingSlash,
  routes: [

    //ONBOARDING
    GoRoute(
      name: MealTripsRouteStrings.onboarding,
      path: MealTripsRouteStrings.onboarding.addStartingSlash,
      builder: (_, __) => const MealTripsOnboardingScreen()
    ),

    //AUTHENTICATION
    GoRoute(
      name: MealTripsRouteStrings.signUp,
      path: MealTripsRouteStrings.signUp.addStartingSlash,
      builder: (_, __) => const MealTripsSignUpScreen(),
      routes: [
        GoRoute(
          name: MealTripsRouteStrings.signIn,
          path: MealTripsRouteStrings.signIn,
          builder: (_, __) => const MealTripsSignInScreen()
        ),
      ]
    ),
  ]
);
