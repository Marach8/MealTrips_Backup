import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOrderAcceptedScreen extends StatelessWidget {
  final Order pendingOrder;
  const MealTripsOrderAcceptedScreen({
    super.key,
    required this.pendingOrder
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(15, 50, 15, 50),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      MealTripsOtherStrings.ORDER_ACCEPTED,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: MealTripsFontSizes.size24
                      )
                    ),
                  ),
                  Gap(15.h),
                  Text(
                    textAlign: TextAlign.center,
                    maxLines: 5,
                    MealTripsOtherStrings.START_PACKAGING,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: MealTripsFontSizes.size16
                    )
                  ),
                  Gap(60.h),
            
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
                                    item.meal.toString(),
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
          
                  Text(
                    pendingOrder.total!,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: MealTripsFontSizes.size24
                    )
                  ),
                  Gap(15.h),
                  MealTripsRowOfNameOfCustomer(
                    customerName: MealTripsOtherStrings.ORDER_BY + pendingOrder.user!.firstname!,
                  )
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MealTripsCustomContainer(
                width: double.infinity,
                child: MealTripsElevatedButtonWidget(
                  onPressed: ()async{
                    context.pushNamed(MealTripsRoutes.CHOOSE_LOCATION);
                  },
                  buttonTitle: MealTripsOtherStrings.PROCEED_2_REQUEST_DISPATCHER,
                ),
              ),
              Gap(10.h),
              MealTripsCustomContainer(
                width: double.infinity,
                child: MealTripsOutlinedButtonWidget(
                  onPressed: () => context.pop(),
                  buttonTitle: MealTripsOtherStrings.REJECT_ORDER,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}