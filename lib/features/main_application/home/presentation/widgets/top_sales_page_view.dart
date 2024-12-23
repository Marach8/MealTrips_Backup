import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsTopSalesPageViewWidget extends ConsumerWidget {
  const MealTripsTopSalesPageViewWidget({super.key});

  @override
  Widget build(context, ref) {
    final pageController = ref.watch(globalPageControllerProvider(MealTripsOtherStrings.TOP_SALES));
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.TOP_SALES));
    final topSales = ref.read(homeDetailsProvider.notifier).getTopMeals;

    if(isLoading ?? false){
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: MealTripsLoadingIndicatorWidget(color: MealTripsColors.vendorSideBgColor),
      );
    }

    if((topSales?.data ?? []).isEmpty){
      return Padding(
        padding: const EdgeInsets.all(15),
        child: MealTripsEmptyStateWidget(
          height: 110.h,
          title: MealTripsOtherStrings.NO_TOP_SALES,
          imagePath: MealTripsImageStrings.EMPTY_ORDERS_ICON,
          subtitle: MealTripsOtherStrings.TOP_SALES_WILL_APPEAR,
          onTap: () async{
            final response = await ref.read(homeDetailsProvider.notifier).getAllTopSales();
            if(!response.isSuccessful!){
              showSuccessOrFailureNotification(response: response);
            }
          }
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MealTripsCustomContainer(
          padding: const EdgeInsets.only(left: 15),
          alignment: Alignment.centerLeft,
          child: Text(
            MealTripsOtherStrings.TOP_SALES,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: MealTripsColors.darkerGrey
            )
          ),
        ),
        Gap(10.h),
        MealTripsCustomContainer(
          padding: const EdgeInsets.all(15),
          color: MealTripsColors.white.withOpacity(0.5),
          height: 320.h,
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
                  physics: const BouncingScrollPhysics(),
                  controller: pageController,
                  children: (topSales?.data ?? []).map(
                    (item){
                      final total = int.tryParse(item.totalSales ?? '');
                      final isASale = (total ?? 0) == 1;
                      return  SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: MealTripsImageLoaderWidget(
                                imagePath: item.product?.images?.first ?? MealTripsImageStrings.ONBOARDING_RECT,
                              ),
                            ),
                            const Gap(10),
                            Row(
                              children: [
                                Text(
                                  item.product?.name ?? '',
                                  style: Theme.of(context).textTheme.headlineSmall
                                ),
                                const Spacer(),
                                MealTripsCustomContainer(
                                  color: MealTripsColors.brandOrange.withOpacity(0.1),
                                  radius: 2,
                                  padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const MealTripsImageLoaderWidget(
                                        imagePath: MealTripsImageStrings.NAIRA_ICON_ORANGE,
                                        height: 15,
                                      ),
                                      Text(
                                        (item.product?.price ?? 0).toString().formatPrice(),
                                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                          fontSize: MealTripsFontSizes.size14,
                                          color: MealTripsColors.brandrange
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            const Gap(10),
                            Text(
                              item.product?.description ?? '',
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
                                  isASale ? '${item.totalSales} ORDER' : '${item.totalSales} ORDERS',
                                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: MealTripsColors.darkGreenBgColor,
                                  ),
                                ),
                                const Gap(10),
                        
                                MealTripsCircleAvatar(diameter: 5, color: MealTripsColors.darkGreenBgColor,),
                        
                                const Gap(10),
                                Text(
                                  (item.lastOrdered ?? '').formatDateTime(),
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
            count: topSales?.data?.length ?? 0,
            effect: ExpandingDotsEffect(
              dotColor: MealTripsColors.unselectedIndicatorColor,
              activeDotColor: MealTripsColors.brandrange,
              dotHeight: 8, spacing: 4, expansionFactor: 5, dotWidth: 8
            ),
          ),
        )
      ],
    );
  }
}