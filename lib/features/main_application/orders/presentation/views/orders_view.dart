import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOrdersViewWidget extends ConsumerWidget {
  const MealTripsOrdersViewWidget({super.key});

  @override
  Widget build(context, ref) {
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
              isLoading ? MealTripsLoadingIndicatorWidget(
                color: MealTripsColors.brandPurple, 
                size: 25.dg, strokeWidth: 2,
              ) : const SizedBox.shrink(),
              isLoading ? const Gap(30) : const SizedBox.shrink(),
      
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