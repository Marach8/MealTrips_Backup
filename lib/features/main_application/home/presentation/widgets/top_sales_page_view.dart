import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsTopSalesPageViewWidget extends ConsumerWidget {
  const MealTripsTopSalesPageViewWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageController = ref.watch(globalPageControllerProvider(MealTripsOtherStrings.TOP_SALES));
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.TOP_SALES));
    final topMeals = ref.read(homeDetailsProvider.notifier).getTopMeals;

    if(isLoading ?? false){
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: MealTripsLoadingIndicatorWidget(color: MealTripsColors.vendorSideBgColor),
      );
    }

    if(topMeals == null){
      return Center(
        child: GestureDetector(
          onTap: () => ref.read(homeDetailsProvider.notifier).getAllTopSales(),
          child: Text(
            MealTripsOtherStrings.REFRESH,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontSize: MealTripsFontSizes.size16,
              color: MealTripsColors.darkGreenBgColor
            ),
          ),
        ),
      );  
    }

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
              Expanded(
                child: PageView(
                  controller: pageController,
                  children: (topMeals.data?.meals ?? []).map(
                    (item){
                      return  SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: MealTripsImageLoaderWidget(
                                imagePath: item.images?.first ?? MealTripsImageStrings.ONBOARDING_RECT,
                              ),
                            ),
                            const Gap(10),
                            Row(
                              children: [
                                Text(
                                  item.name ?? '',
                                  style: Theme.of(context).textTheme.headlineSmall
                                ),
                                const Spacer(),
                                MealTripsCustomContainer(
                                  color: MealTripsColors.brandOrange.withOpacity(0.1),
                                  radius: 2,
                                  padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                                  child: Text(
                                    MealTripsOtherStrings.N + (item.price ?? '').toString(),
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
                              item.description ?? '',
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
                      );
                    }
                  ).toList()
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
              count: topMeals?.data?.meals?.length ?? 0,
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