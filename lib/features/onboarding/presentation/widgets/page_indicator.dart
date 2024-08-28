import 'package:mealtrips_vendor_v2/global_export.dart';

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