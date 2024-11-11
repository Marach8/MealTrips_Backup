import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsOrdersViewWidget extends ConsumerWidget {
  const MealTripsOrdersViewWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allOrders = ref.read(homeDetailsProvider.notifier).getListOfOrders;
    final homeDetailsState = ref.watch(homeDetailsProvider);
    final isLoading = homeDetailsState is AsyncLoading;

    final pendingOrders = allOrders?.where(
      (order) => order.status == OrderStatusEnum.pending.name
    ).toList();

    final processingOrders = allOrders?.where(
      (order) => order.status == MealTripsOtherStrings.PENDING_PAYMENT
    ).toList();

    final deliveredOrders = allOrders?.where(
      (order) => order.status == OrderStatusEnum.completed.name
    ).toList();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        backgroundColor: MealTripsColors.uploadProductBgColor,
        body: SafeArea(
          child: DefaultTabController(
            length: 4,
            child: Column(
              children: [
                const Gap(30),
                isLoading ? MealTripsLoadingIndicatorWidget(
                  color: MealTripsColors.darkGreenBgColor, size: 15,
                ) : const SizedBox.shrink(),
                isLoading ? const Gap(30) : const SizedBox.shrink(),
                MealTripsCustomContainer(
                  width: MealTripsHelperFunctions.getScreenWidth(context),
                  child: TabBar(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.zero,
                    indicatorPadding: EdgeInsets.zero,
                    labelPadding: EdgeInsets.zero,
                    labelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: MealTripsColors.darkGreenBgColor,
                    ),
                    unselectedLabelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: MealTripsColors.lightBlack
                    ),
                    tabAlignment: TabAlignment.fill,
                    indicatorColor: MealTripsColors.darkGreenBgColor,
                    labelColor: MealTripsColors.darkGreenBgColor,
                    splashFactory: NoSplash.splashFactory,
                    dividerColor: MealTripsColors.radioBttnColor,
                    tabs: [
                      MealTripsOtherStrings.ALL,
                      MealTripsOtherStrings.PENDING,
                      MealTripsOtherStrings.PROCESSING,
                      MealTripsOtherStrings.DELIVERED
                    ].map(
                      (string){
                        return Tab(
                          height: 25,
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
                      MealTripsAllOrdersTabView(orders: allOrders),
                      MealTripsPendingOrdersTabView(pendingOrders: pendingOrders),
                      MealTripsProcessingOrdersTabView(processingOrders: processingOrders),
                      MealTripsDeliveredOrdersTabView(deliveredOrders: deliveredOrders)
                    ],
                  ),
                )
              ],
            ),
          ),
        )
      ),
    );
  }
}