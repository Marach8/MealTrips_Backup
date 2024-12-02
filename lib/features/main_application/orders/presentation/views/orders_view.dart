import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOrdersViewWidget extends ConsumerWidget {
  const MealTripsOrdersViewWidget({super.key});

  @override
  Widget build(context, ref) {
    ref.watch(globalBooleanProvider(MealTripsOtherStrings.REFRESH_ORDERS));
    
    final isLoading = ref.watch(homeDetailsProvider) is AsyncLoading;
    final allOrders = ref.read(homeDetailsProvider.notifier).getListOfOrders;

    final pendingOrders = allOrders?.where(
      (order) => order.status == OrderStatusEnum.pending.name || 
        order.status == OrderStatusEnum.pending_payment.name
    ).toList();

    final processingOrders = allOrders?.where(
      (order) => order.status != OrderStatusEnum.pending.name && 
        order.status != OrderStatusEnum.pending_payment.name && 
        order.status != OrderStatusEnum.completed.name &&
        order.status != OrderStatusEnum.rejected.name &&
        order.status != OrderStatusEnum.cancelled.name
    ).toList();

    final deliveredOrders = allOrders?.where(
      (order) => order.status == OrderStatusEnum.completed.name
    ).toList();

    final cancelledOrders = allOrders?.where(
      (order) => order.status == OrderStatusEnum.cancelled.name
    ).toList();

    return MealTripsAbsorbPointerWidget(
      shouldAbsorb: isLoading,
      child: SafeArea(
        child: DefaultTabController(
          length: 4,
          child: Column(
            children: [
              const Gap(30),
              isLoading ? Padding(
                padding: EdgeInsets.only(bottom: 30.h),
                child: MealTripsLoadingIndicatorWidget(
                  color: MealTripsColors.brandPurple, 
                  size: 25.h, strokeWidth: 2,
                ),
              ) : Consumer(
                builder: (_, ref1, __) {
                  final shouldShow = ref1.watch(globalBooleanProvider(MealTripsOtherStrings.CHECKOUT_NEW_ORDERS)) ?? false;
                  return MealTripsAnimatedCrossFadeWidget(
                    condition: shouldShow,
                    secondChild: const SizedBox.shrink(),
                    firstChild: MealTripsCustomContainer(
                      onTap: () => ref.read(homeDetailsProvider.notifier).fetchAllOrders(),
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 20.w),
                      child: Text(
                        MealTripsOtherStrings.CHECKOUT_NEW_ORDERS,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: MealTripsColors.brandGreen
                        )
                      ),
                    ),
                  );
                }
              ),
                
              MealTripsCustomContainer(
                width: MealTripsHelperFunctions.getScreenWidth(context),
                child: TabBar(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.zero,
                  indicatorPadding: EdgeInsets.zero,
                  labelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: MealTripsColors.darkGreenBgColor,
                  ),
                  unselectedLabelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: MealTripsColors.lightBlack
                  ),
                  tabAlignment: TabAlignment.fill,
                  indicatorColor: MealTripsColors.brandGreen,
                  labelColor: MealTripsColors.brandGreen,
                  splashFactory: NoSplash.splashFactory,
                  dividerColor: MealTripsColors.secondaryWhite,
                  tabs: [
                    MealTripsOtherStrings.PENDING,
                    MealTripsOtherStrings.PROCESSING,
                    MealTripsOtherStrings.DELIVERED,
                    OrderStatusEnum.cancelled.name.capitalize
                  ].map(
                    (string){
                      return Tab(
                        height: 30.h,
                        text: string,
                      );
                    }
                  ).toList()
                ),
              ),
              
              Expanded(
                child: TabBarView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    MealTripsPendingOrdersTabView(pendingOrders: pendingOrders),
                    MealTripsProcessingOrdersTabView(processingOrders: processingOrders),
                    MealTripsDeliveredOrdersTabView(deliveredOrders: deliveredOrders),
                    MealTripsCancelledOrdersTabView(cancelledOrders: cancelledOrders)
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}