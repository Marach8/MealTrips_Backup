import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsHomeViewWidget extends ConsumerWidget {
  const MealTripsHomeViewWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userData = ref.read(homeDetailsProvider.notifier).getLoggedInUserData;
    
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
            child: Row(
              children: [
                Text(
                  '${MealTripsOtherStrings.WElCOME} ${(userData?.data?.user?.fullname ?? 'New User')}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const Spacer(),
                GestureDetector(
                  onTap: (){},
                  child: const MealTripsNotificationIcon()
                ),
              ],
            ),
          ),
          MealTripsCustomContainer(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              userData?.data?.user?.profile?.businessName ?? '',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: MealTripsFontWeights.black
              ),
            ),
          ),
          
          Gap(20.h),
    
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: MealTripsContainerWithVendorBalance(),
          ),
    
          Gap(20.h),
    
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Consumer(
              builder: (_, ref, __){
                final isLoading = ref.watch(homeDetailsProvider) is AsyncLoading;
                final listOfOrders = ref.read(homeDetailsProvider.notifier).getListOfOrders;

                final pendingOrders = listOfOrders?.where(
                  (order) => order.status == MealTripsOtherStrings.PENDING.toLowerCase()
                ).toList();
            
                if(isLoading){
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: MealTripsLoadingIndicatorWidget(color: MealTripsColors.vendorSideBgColor),
                  );
                }
            
                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          MealTripsOtherStrings.PENDING_ORDERS,
                          style: Theme.of(context).textTheme.headlineSmall
                        ),
                        const Gap(15),
                
                        MealTripsCustomContainer(
                          color: MealTripsColors.brandOrange.withOpacity(0.1),
                          height: 20, width: 20,
                          boxShape: BoxShape.circle,
                          alignment: Alignment.center,
                          child: Text(
                            pendingOrders?.length.toString() ?? '',
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontSize: MealTripsFontSizes.size14,
                              color: MealTripsColors.brandOrange
                            ),
                          ),
                        )
                      ],
                    ),
                
                    Gap(20.h),
                    ...(pendingOrders ?? []).take(3).map(
                      (pendingOrder){
                        final orderTime = pendingOrder.items?.first.date;
                        final formattedTime = MealTripsHelperFunctions.formatSendingTime(orderTime);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            onTap: () => context.pushNamed(
                              MealTripsRoutes.FULL_ORDER_REQUEST,
                              extra: pendingOrder
                            ),
                            tileColor: MealTripsColors.white.withOpacity(0.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                              side: BorderSide(color: MealTripsColors.dimWhite)
                            ),
                            title: Text(
                              (pendingOrder.user?.firstname ?? MealTripsOtherStrings.A_NEW_USER)
                                + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontSize: MealTripsFontSizes.size14
                              ),
                            ),
                            subtitle: Text(
                              formattedTime,
                              style: Theme.of(context).textTheme.bodySmall
                            ),
                            trailing: const Icon(Icons.keyboard_arrow_right_sharp),
                          ),
                        );
                      }
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: (pendingOrders == null || pendingOrders.isEmpty) ? GestureDetector(
                        onTap: () => ref.read(homeDetailsProvider.notifier).getAllOrders(),
                        child: Text(
                          MealTripsOtherStrings.REFRESH,
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontSize: MealTripsFontSizes.size16,
                            color: MealTripsColors.darkGreenBgColor
                          ),
                        ),
                      ) : GestureDetector(
                        onTap: () => MealTripsHelperFunctions.setAProvider(
                          provider: globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR),
                          value: 1,
                          context: context
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'See all ${pendingOrders.length} orders',
                              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontSize: MealTripsFontSizes.size16,
                                color: MealTripsColors.darkGreenBgColor
                              ),
                            ),
                            const Gap(5),
                            Icon(
                              Icons.arrow_right_alt_outlined,
                              color: MealTripsColors.darkGreenBgColor,
                            )
                          ],
                        ),
                      ),
                    ),
                  ]
                );
                
              },
            ),
          ),
          Gap(20.h),

          MealTripsCustomContainer(
            padding: const EdgeInsets.only(left: 15),
            alignment: Alignment.centerLeft,
            child: Text(
              MealTripsOtherStrings.TOP_SALES,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const Gap(10),
    
          const MealTripsTopSalesPageViewWidget(),
    
          const Padding(
            padding: EdgeInsets.fromLTRB(15, 30, 15, 50),
            child: MealTripsFinishSettingUpProfileWidget(),
          )
        ],
      ),
    );
  }
}
