import 'package:go_router/go_router.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/route_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/helpers/extensions/string_extensions.dart';

import '../../../features/onboarding/presentation/views/onboarding_screen.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: MealTripsRouteStrings.onboarding.addStartingSlash,
  routes: [
    GoRoute(
      name: MealTripsRouteStrings.onboarding,
      path: MealTripsRouteStrings.onboarding.addStartingSlash,
      builder: (_, __) => const MealTripsOnboardingScreen()
    ),
  ]
);
