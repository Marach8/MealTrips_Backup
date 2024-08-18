import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../shared/global_providers.dart';
import '../../../../shared/utils/constants/colors.dart';
import '../../../../shared/utils/constants/strings/other_strings.dart';
import '../../../../shared/widgets/animated_crossfade_widget.dart';
import '../../../../shared/widgets/elevated_button_widget.dart';
import 'page_indicator.dart';

class MealTripsOnboardingIndicatorAndButtonsWidget extends ConsumerWidget {
  const MealTripsOnboardingIndicatorAndButtonsWidget({
    super.key,
    required this.pageController,
  });

  final PageController pageController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = ref.watch(globalIntProvider(MealTripsOtherStrings.allYourFav));
    final isInLastPage = page == 2;
    
    return Column(
      children: [
        MealTripsOnboardingPageIndicatorWidget(pageController: pageController),
        Gap(50.h),
        MealTripsElevatedButtonWidget(                        
          buttonTitle: isInLastPage ? 
            MealTripsOtherStrings.getStarted :
              MealTripsOtherStrings.cContinue,
          onPressed: (){
            pageController.nextPage(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeIn
            );
          }
        ),
        Gap(5.h),
        MealTripsAnimatedCrossFadeWidget(
          condition: isInLastPage,
          firstChild: const SizedBox.shrink(),
          secondChild: MealTripsElevatedButtonWidget(
            buttonFgColor: MealTripsColors.brandBlack,
            buttonBgColor: MealTripsColors.dimWhite,
            buttonTitle: MealTripsOtherStrings.skip,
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