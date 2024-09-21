import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsFullOrderRequestScreen extends ConsumerWidget {
  final Order pendingOrder;

  const MealTripsFullOrderRequestScreen({
    super.key,
    required this.pendingOrder
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final acceptBtnLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER)) ?? false;
    final rejectBtnLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.REJECT_ORDER)) ?? false;
    final isLoading = acceptBtnLoading || rejectBtnLoading;

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: const MealTripsAppBarWithBackArrow(
            titleText: MealTripsOtherStrings.ORDER_REQUEST,
          ),
        
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MealTripsPurchaseCostWidget(pendingOrder: pendingOrder),
                Gap(20.h),
                const MealTripsRowOfOrderSummaryWidget(), 
        
                ...pendingOrder.items!.map(
                  (item){
                    
                    return Padding(
                      padding: EdgeInsets.fromLTRB(15, 20.h, 15, 0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [                      
                          Row(
                            children: [
                              Text(
                                MealTripsOtherStrings.PLATE + (pendingOrder.total).toString(),
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontSize: MealTripsFontSizes.size16
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                Icons.keyboard_arrow_right_sharp,
                                color: MealTripsColors.lightBlack,
                              )
                            ],
                          ),
                          Divider(color: MealTripsColors.lightBlack, thickness: 0.2),
                          Gap(15.h),
        
                          Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: Row(
                              children: [
                                Text(
                                  item.itemsCount! + MealTripsOtherStrings.X,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                Gap(5.h),
                                Text(
                                  item.meal?.name ?? 'New meal',
                                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    fontSize: MealTripsFontSizes.size14,
                                  ),
                                ),
                                const Spacer(),
                                MealTripsCustomContainer(
                                  padding: const EdgeInsets.fromLTRB(6, 3, 6, 3),
                                  radius: 25,
                                  color: MealTripsColors.brandOrange.withOpacity(0.1),
                                  child: Text(
                                    MealTripsOtherStrings.N + item.total!,
                                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      color: MealTripsColors.brandOrange,
                                      fontSize: MealTripsFontSizes.size14
                                    ),
                                  )
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                ),
        
                Gap(30.h),
        
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      const Icon(Icons.fire_truck_outlined),
                      Gap(10.w),
                      Text(
                        MealTripsOtherStrings.DELIVERY_ADRS,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: MealTripsColors.brandBlack
                        ),
                      )
                    ],
                  ),
                ),
                Gap(20.h),
        
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Text(
                    maxLines: 10,
                    pendingOrder.deliveryInfo!.address!,
                    style: Theme.of(context).textTheme.bodySmall
                  ),
                ),
        
                const Gap(100),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: MealTripsRowOfRejectOrAcceptOrderButtons(
              pendingOrder: pendingOrder,
              acceptBtnLoading: acceptBtnLoading,
              rejectBtnLoading: rejectBtnLoading,
            ),
          ),
        ),
      )
    );
  }
}

