import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsFullOrderRequestScreen extends StatelessWidget {
  final MealTripsPendingOrderModel pendingOrder;

  const MealTripsFullOrderRequestScreen({
    super.key,
    required this.pendingOrder
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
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

              ...pendingOrder.mapOfOrders.entries.map(
                (order){
                  return Padding(
                    padding: EdgeInsets.fromLTRB(15, 20.h, 15, 0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [                      
                        Row(
                          children: [
                            Text(
                              MealTripsOtherStrings.PLATE + (order.key + 1).toString(),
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
                        ...order.value.map(
                          (productDetails) => Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: Row(
                              children: [
                                Text(
                                  productDetails.numberOfNeeded + MealTripsOtherStrings.X,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                Gap(5.h),
                                Text(
                                  productDetails.nameOfProduct,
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
                                    MealTripsOtherStrings.N + productDetails.price,
                                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      color: MealTripsColors.brandOrange,
                                      fontSize: MealTripsFontSizes.size14
                                    ),
                                  )
                                )
                              ],
                            ),
                          )
                        )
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
                  '35 Obalabi Street, White house bustop, Governor road, Buruku Benue.',
                  style: Theme.of(context).textTheme.bodySmall
                ),
              ),

              const Gap(100),
            ],
          ),
        ),
        bottomNavigationBar: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: MealTripsRowOfRejectOrAcceptOrderButtons(),
        ),
      )
    );
  }
}

