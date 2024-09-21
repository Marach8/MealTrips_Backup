import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsTopSalesPageViewWidget extends ConsumerWidget {
  const MealTripsTopSalesPageViewWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageController = ref.watch(globalPageControllerProvider(MealTripsOtherStrings.TOP_SALES));
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MealTripsCustomContainer(
          padding: const EdgeInsets.all(15),
          color: MealTripsColors.white.withOpacity(0.5),
          height: 320,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 6),
              blurRadius: 16,
              color: MealTripsColors.shadowColor
            )
          ],
          width: MealTripsHelperFunctions.getScreenWidth(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                MealTripsOtherStrings.TOP_SALES,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const Gap(10),
              Expanded(
                child: PageView(
                  controller: pageController,
                  children: List.generate(
                    4,
                    (_) => SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          const MealTripsImageLoaderWidget(
                            imagePath: MealTripsImageStrings.ONBOARDING_RECT,
                          ),
                          const Gap(10),
                          Row(
                            children: [
                              Text(
                                'Jollof rice & Plantain',
                                style: Theme.of(context).textTheme.headlineSmall
                              ),
                              const Spacer(),
                              MealTripsCustomContainer(
                                color: MealTripsColors.brandOrange.withOpacity(0.1),
                                radius: 2,
                                padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                                child: Text(
                                  'N2,000',
                                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    fontSize: MealTripsFontSizes.size14,
                                    color: MealTripsColors.brandOrange
                                  ),
                                ),
                              )
                            ],
                          ),
                          const Gap(10),
                          Text(
                            'Chinese peppered rice with shrimps, lettuce, broccolli and fied tuna.',
                            maxLines: 10,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: MealTripsColors.brandBlack
                            ),
                          ),
                          const Gap(10),
                          Row(
                            children: [
                              const MealTripsImageLoaderWidget(
                                imagePath: MealTripsImageStrings.BLACK_RECEIPT_ICON,
                              ),
                              Text(
                                '12 ORDERS',
                                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: MealTripsColors.darkGreenBgColor,
                                ),
                              ),
                              const Gap(10),
                      
                              MealTripsCircleAvatar(diameter: 5, color: MealTripsColors.darkGreenBgColor,),
                      
                              const Gap(10),
                              Text(
                                '10 DAYS AGO',
                                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: MealTripsColors.darkGreenBgColor,
                                  fontWeight: MealTripsFontWeights.regular
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  )
                ),
              ),
            ],
          ),
        ),
        const Gap(20),
        Align(
            alignment: Alignment.center,
            child: SmoothPageIndicator(
              controller: pageController,
              count: 4,
              effect: ExpandingDotsEffect(
                dotColor: MealTripsColors.unselectedIndicatorColor,
                activeDotColor: MealTripsColors.brandOrange,
                 dotHeight: 8,
                 spacing: 4,
                 expansionFactor: 5,
                 dotWidth: 8
              ),
            ),
          )
      ],
    );
  }
}