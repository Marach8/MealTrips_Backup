import 'package:flutter/material.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class MealTripsOnboardingPageIndicatorWidget extends StatelessWidget {
  final PageController pageController;
  const MealTripsOnboardingPageIndicatorWidget({
    super.key,
    required this.pageController
  });

  @override
  Widget build(BuildContext context,) {
    return SmoothPageIndicator(
      controller: pageController,
      count: 3,
      effect: ExpandingDotsEffect(
        activeDotColor: MealTripsColors.selectedIndicatorColor,
        dotHeight: 8,
        dotColor: MealTripsColors.unselectedIndicatorColor,
        expansionFactor: 10,
        spacing: 6,
        dotWidth: 8
      ),
    );
  }
}