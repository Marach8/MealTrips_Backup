import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPendingOrdersInTheHomeViewWidget extends StatelessWidget {
  const MealTripsPendingOrdersInTheHomeViewWidget({
    super.key,
  });

  @override
  Widget build(context) {
    return Consumer(
      builder: (_, ref, __){
        ref.watch(globalBooleanProvider(MealTripsOtherStrings.REFRESH_ORDERS));

        final isLoading = ref.watch(homeDetailsProvider) is AsyncLoading;
        final listOfOrders = ref.read(homeDetailsProvider.notifier).getListOfOrders;
    
        final pendingOrders = listOfOrders?.where(
          (order) => order.status == OrderStatusEnum.pending.name
        ).toList();
        
        if(isLoading){
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: MealTripsLoadingIndicatorWidget(color: MealTripsColors.brandPurple),
          );
        }
    
        if((pendingOrders ?? []).isEmpty){
          return MealTripsEmptyStateWidget(
            height: 110.h,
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
            ...(pendingOrders ?? []).take(5).map(
              (pendingOrder){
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
                    subtitle: Consumer(
                      builder: (_, ref, __) {
                        final up2DateTime = ref.watch(globalStringProvider(pendingOrder.id ?? ''));
                        return Text(
                          up2DateTime,
                          style: Theme.of(context).textTheme.bodySmall
                        );
                      }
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
                      pendingOrders?.length == 1 ? MealTripsOtherStrings.SEE_THIS_ORDER
                       : 'See all ${pendingOrders?.length} orders',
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
    );
  }
}
