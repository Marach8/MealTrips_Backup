import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHomeViewWidget extends StatelessWidget {
  const MealTripsHomeViewWidget({
    super.key,
  });

  @override
  Widget build(context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(15.w, kToolbarHeight*0.3, 15.w, 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer(
                  builder: (_, ref, __) {                      
                    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));
                    final vendorData = ref.read(homeDetailsProvider.notifier).getVendorProfile;

                    if(isLoading ?? false){
                      return MealTripsLoadingIndicatorWidget(
                        color: MealTripsColors.vendorSideBgColor
                      );
                    }
                
                    if(vendorData == null){
                      return  MealTripsRefreshWidget(
                        onRefresh: () async{
                          final response = await ref.read(homeDetailsProvider.notifier).fetchVendorProfile();
                          if(!response.isSuccessful!){
                            showSuccessOrFailureNotification(response: response);
                          }
                        }
                      );
                    }

                    final bizName = vendorData.data?.profile?.businessName;
                    return Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            MealTripsOtherStrings.WELCOME,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: MealTripsColors.brandGreen
                            ),
                          ),
                          Text(
                            bizName ?? bizName ?? MealTripsOtherStrings.NEW_USER,
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: MealTripsColors.brandGreen,
                              fontWeight: MealTripsFontWeights.black
                            ),
                          )
                        ],
                      ),
                    );
                  }
                ),
                Gap(10.w),
                const MealTripsNotificationWidget()
              ],
            ),
          ),
    
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: MealTripsContainerWithVendorBalance(),
          ),
    
          Gap(40.h),
    
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Consumer(
              builder: (_, ref, __){
                final isLoading = ref.watch(homeDetailsProvider) is AsyncLoading;
                final listOfOrders = ref.read(homeDetailsProvider.notifier).getListOfOrders;

                final pendingOrders = listOfOrders?.where(
                  (order) => order.status == OrderStatusEnum.pending.name || 
                    order.status == OrderStatusEnum.pending_payment.name
                ).toList();
                
                if(isLoading){
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: MealTripsLoadingIndicatorWidget(color: MealTripsColors.brandPurple),
                  );
                }

                if((pendingOrders ?? []).isEmpty){
                  return MealTripsEmptyStateWidget(
                    height: 110.dg,
                    title: MealTripsOtherStrings.NO_ORDERS,
                    subtitle: MealTripsOtherStrings.ORDERS_WILL_APPEAR,
                    imagePath: MealTripsImageStrings.EMPTY_ORDERS_ICON,
                  );
                }
            
                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          MealTripsOtherStrings.PENDING_ORDERS,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: MealTripsColors.darkerGrey
                          )
                        ),
                        const Gap(15),
                
                        MealTripsCustomContainer(
                          color: MealTripsColors.brandrange.withOpacity(0.1),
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
                            subtitle: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  (orderTime ?? '').formatDateTime(showDetailed: true),
                                  style: Theme.of(context).textTheme.bodySmall
                                ),
                                Gap(20.w),
                                Expanded(
                                  child: Text(
                                    maxLines: 2,
                                    orderTime ?? '',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: MealTripsColors.brandOrange
                                    )
                                  ),
                                ),
                              ],
                            ),
                            trailing: const Icon(Icons.keyboard_arrow_right_sharp),
                          ),
                        );
                      }
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: ((pendingOrders ?? []).isEmpty) ? const SizedBox.shrink()
                        : GestureDetector(
                        onTap: () => MealTripsHelperFunctions.setAProvider(
                          provider: globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR),
                          value: 1,
                          context: context
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'See all ${pendingOrders?.length} orders',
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

          Gap(40.h),    
          const MealTripsTopSalesPageViewWidget(),  
        ],
      ),
    );
  }
}
