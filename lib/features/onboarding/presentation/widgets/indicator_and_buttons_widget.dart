import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOnboardingIndicatorAndButtonsWidget extends ConsumerWidget {
  const MealTripsOnboardingIndicatorAndButtonsWidget({
    super.key,
    required this.pageController,
  });

  final PageController pageController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = ref.watch(globalIntProvider(MealTripsOtherStrings.ALL_YOUR_FAV));
    final isInLastPage = page == 2;
    
    return Column(
      children: [
        MealTripsOnboardingPageIndicatorWidget(pageController: pageController),
        Gap(50.h),
        MealTripsElevatedButtonWidgetWithAnimation(
          removeAnimation: page == 0,                
          buttonTitle: isInLastPage ? 
            MealTripsOtherStrings.GET_STARTED :
              MealTripsOtherStrings.CONTINUE,
          onPressed: (){
            if(page == 2){
              context.goNamed(MealTripsRouteStrings.VERIFY_LOCATION);
            }
            else {
              pageController.nextPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeIn
              );
            }
          }
        ),
        Gap(5.h),
        MealTripsAnimatedCrossFadeWidget(
          condition: isInLastPage,
          firstChild: const SizedBox.shrink(),
          secondChild: MealTripsElevatedButtonWidget(
            buttonFgColor: MealTripsColors.brandBlack,
            buttonBgColor: MealTripsColors.dimWhite,
            buttonTitle: MealTripsOtherStrings.SKIP,
            onPressed: () => pageController.animateToPage(
              2,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeIn
            )
          ),
        ),
      ],
    );
  }
}