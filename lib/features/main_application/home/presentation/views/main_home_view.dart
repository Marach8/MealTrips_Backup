import 'package:mealtrips_vendor_v2/global_export.dart';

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
                  MealTripsOtherStrings.WElCOME + (userData?.data?.user?.fullname ?? 'new User'),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const Spacer(),
                GestureDetector(
                  onTap: (){},
                  child: const Icon(Iconsax.search_normal_14),
                ),
                MealTripsCustomContainer(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  height: 25,
                  width: 1,
                  color: MealTripsColors.lightBlack,
                  child: const SizedBox.shrink(),
                ),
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
              'The Foodie Kitchen',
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
            child: Column(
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
                        '5',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontSize: MealTripsFontSizes.size14,
                          color: MealTripsColors.brandOrange
                        ),
                      ),
                    )
                  ],
                ),
            
                Gap(20.h),
            
                ...listOfPendingOrders.map(
                  (pendingOrder){
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        onTap: () => context.pushNamed(
                          MealTripsRouteStrings.FULL_ORDER_REQUEST,
                          extra: pendingOrder
                        ),
                        tileColor: MealTripsColors.white.withOpacity(0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                          side: BorderSide(color: MealTripsColors.dimWhite)
                        ),
                        title: Text(
                          pendingOrder.customerName + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),
                        ),
                        subtitle: Text(
                          pendingOrder.timeOfOrder,
                          style: Theme.of(context).textTheme.bodySmall
                        ),
                        trailing: const Icon(Icons.keyboard_arrow_right_sharp),
                      ),
                    );
                  }
                ),
            
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'See all 5 orders',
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
              ],
            ),
          ),
          Gap(20.h),
    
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
